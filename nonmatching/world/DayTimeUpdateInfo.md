# DayTime::UpdateInfo() (0x320318, 2332 B) - nonmatching (operand order of four float products)

Unit `tu-day-time`, its flags unchanged, measured with `tryunit --measure`. Eight forms were compiled. The last form has retail's size (2332 B), stack frame, block order, calls, literals and
registers. The only difference is the operand order of four `__aeabi_fmul` calls when the light colours are
scaled (`m` is `g_globalMult * g_diffMult` or `g_globalMult * g_ambMult`):

| Product | Retail | Form 6 |
| --- | --- | --- |
| used light diffuse b | m, b | m, b |
| used light diffuse g | g, m | m, g |
| used light diffuse r | m, r | m, r |
| used light ambient b | m, b | b, m |
| used light ambient g | m, g | g, m |
| used light ambient r | r, m | m, r |

The source writes every product as `channel * f` in one `SColorf::operator*`, yet the order varies per
channel in retail and in our object. GCC appears to put the SSA name with the lower version first, so the
order would follow from how the colour locals are split and renumbered, not from the written order.

| Form | Size | Change |
| --- | --- | --- |
| 1 | 2344 | first reconstruction |
| 2 | 2352 | `isInRange` and `clamp` helpers, light type at +88, second fog parameter id + 2 |
| 3 | 2304 | separate `position` and `ratio`, night time in its own variable; frame correct |
| 4 | 2320 | no `__builtin_expect` in the light release, `light` copy of the final colour |
| 5 | 2332 | `ratio = (ratio - 0.5f) * 2.0f` before the call, `directName` local |
| 6 | 2332 | the night ratio written in both arms of `now < NightStart` |

Findings that hold in the last form:
- `isInRange(now, start, duration)` as an inline helper loads both globals before the first compare.
- GCC 4.4 appears not to coalesce variables with different names, so the raw quotient and the clamped ratio need
  two variables, and adding a day must not feed a merged value: writing the ratio in both arms and letting
  the compiler merge the tails gives retail's registers.
- Assigning a product to a variable that also occurs in its operands (`ratio`, `length`) stops GCC from
  delaying the inner expression past the next call.
- With this function in the unit, the two `__builtin_expect` calls in `CLight` and
  `intrusive_ptr_release` are not needed: `setAmbientLightName` then matches without them. Without this
  function the unit needs them.

Not tried: scaling the colours without the `light` and `color` copies, a member `setDiffuse`, or another
order of the colour operators.

The diff applies to `src/game/world/DayTime.cpp` as of 2026-12-25 (round 29, form 6 carried over to the current unit: 2332 bytes, only the operands of the four products differ):

```diff
diff --git a/src/game/world/DayTime.cpp b/src/game/world/DayTime.cpp
--- a/src/game/world/DayTime.cpp
+++ b/src/game/world/DayTime.cpp
@@ -12,6 +12,23 @@
 
 extern "C" int sprintf(char* buffer, const char* format, ...);
 extern "C" char* strstr(const char* haystack, const char* needle);
+extern "C" void* memset(void* destination, int value, unsigned int size);
+
+namespace boost {
+template <bool B, class T> struct enable_if_c { typedef T type; };
+template <class T> struct enable_if_c<false, T> {};
+template <class Cond, class T> struct enable_if : enable_if_c<Cond::value, T> {};
+}  // namespace boost
+
+namespace glitch {
+namespace os {
+class Timer {
+public:
+    static unsigned int getTime();
+};
+}  // namespace os
+}
+
 
 namespace glitch {
 namespace core {
@@ -43,6 +60,28 @@ struct vector3d {
     T Z;
 };
 
+template <class T> struct vector2d {
+    vector2d(T x, T y) : X(x), Y(y) {}
+    T X;
+    T Y;
+};
+
+template <class T> class CMatrix4 {
+public:
+    CMatrix4() { memset(M, 0, sizeof(M)); }
+    void makeIdentity()
+    {
+        memset(M, 0, sizeof(M));
+        definitelyIdentity = false;
+        M[0] = 1.0f;
+        M[5] = 1.0f;
+        M[10] = 1.0f;
+        M[15] = 1.0f;
+    }
+    T M[16];
+    bool definitelyIdentity;  // +64
+};
+
 template <typename T>
 struct dimension2d {
     dimension2d(T width, T height) : Width(width), Height(height) {}
@@ -112,6 +151,9 @@ struct SColor {
 
 struct SColorf {
     SColorf() : r(0.0f), g(0.0f), b(0.0f), a(1.0f) {}
+    SColorf(float red, float green, float blue, float alpha)
+        : r(red), g(green), b(blue), a(alpha) {}
+    SColorf operator*(float f) const { return SColorf(r * f, g * f, b * f, a); }
     float r;
     float g;
     float b;
@@ -122,7 +164,7 @@ class CLight {
 public:
     ~CLight()
     {
-        if (__builtin_expect(!ownsMatrix, 1)) {
+        if (!ownsMatrix) {
             void* block = matrix;
             *(void**)block = memory::Matrix4Pool;
             memory::Matrix4Pool = block;
@@ -130,22 +172,119 @@ public:
         matrix = 0;
     }
     int referenceCount;
-    char unknown4[16];
+    SColorf ambient;   // +4
     SColorf diffuse;   // +20
     char unknown36[44];
     void* matrix;      // +80
     bool ownsMatrix;   // +84
+    char unknown85[3];
+    unsigned short type;  // +88
 };
 
 inline void intrusive_ptr_add_ref(CLight* light) { ++light->referenceCount; }
 inline void intrusive_ptr_release(CLight* light)
 {
-    if (__builtin_expect(--light->referenceCount == 0, 1))
+    if (--light->referenceCount == 0)
         delete light;
 }
+
+class CGlobalMaterialParameterManager;
+
+namespace detail {
+template <class T>
+struct SIsValidSetMaterialParamaterOverload {
+    static const bool value = true;
+};
+
+namespace globalmaterialparametermanager {
+struct SEmptyBase;
+}
+
+template <class TMaterial, class THeader>
+class IMaterialParameters {
+public:
+    template <class T>
+    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
+    setParameter(unsigned short id, unsigned int index, const T& value);
+};
+}  // namespace detail
+
+typedef detail::IMaterialParameters<CGlobalMaterialParameterManager,
+                                    detail::globalmaterialparametermanager::SEmptyBase>
+    GlobalMaterialParameters;
+
+class IVideoDriver {
+public:
+    GlobalMaterialParameters* getGlobalMaterialParameters() const { return globalParameters; }
+    unsigned short getFogParameterID() const { return fogParameterID; }
+
+private:
+    char unknown0[228];
+    GlobalMaterialParameters* globalParameters;  // +228
+    char unknown232[18];
+    unsigned short fogParameterID;               // +250: fog colour, then fog range
+};
 }  // namespace video
 
 namespace scene {
+class ITimelineController {
+public:
+    virtual void slot0();
+    virtual void slot1();
+    virtual void slot2();
+    virtual void setTime(int time);             // slot 3
+    virtual void slot4();
+    virtual void slot5();
+    virtual void slot6();
+    virtual void slot7();
+    virtual void slot8();
+    virtual void slot9();
+    virtual void slot10();
+    virtual int getStart() const;               // slot 11
+    virtual void slot12();
+    virtual int getLength() const;              // slot 13
+    virtual void slot14();
+    virtual void slot15();
+    virtual void slot16();
+    virtual void slot17();
+    virtual void setSpeed(float speed);         // slot 18
+};
+
+class ISceneNodeAnimator {
+public:
+    virtual void slot0();
+    virtual void slot1();
+    virtual void slot2();
+    virtual void slot3();
+    virtual void slot4();
+    virtual void slot5();
+    virtual void slot6();
+    virtual void slot7();
+    virtual void slot8();
+    virtual void slot9();
+    virtual void slot10();
+    virtual void slot11();
+    virtual void slot12();
+    virtual void setCurrentAnimation(const char* name);       // slot 13
+    virtual void slot14();
+    virtual void slot15();
+    virtual void slot16();
+    virtual ITimelineController* getTimelineController();      // slot 17
+    virtual void slot18();
+    virtual void slot19();
+    virtual void animate(unsigned int time);                   // slot 20
+};
+
+struct AnimatorNode {
+    AnimatorNode* next;
+    AnimatorNode* previous;
+    ISceneNodeAnimator* value;  // +8
+};
+
+struct AnimatorList {
+    AnimatorNode* first;
+};
+
 // Links of the intrusive child list; a node's own hook follows its vtable pointer.
 struct SceneNodeListHook {
     SceneNodeListHook* next;
@@ -171,8 +310,8 @@ public:
     virtual void slot11();
     virtual void slot12();
     virtual void slot13();
-    virtual void slot14();
-    virtual void slot15();
+    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;  // +0x38
+    virtual void setAbsoluteTransformation(core::CMatrix4<float>& matrix);    // +0x3c
     virtual void slot16();
     virtual void slot17();
     virtual void setVisible(bool visible);        // +0x48
@@ -226,6 +365,7 @@ public:
 class ISceneNode : public ISceneNodeBase, public SceneNodeListHook {
 public:
     ISceneNode* getSceneNodeFromUID(const char* uid);
+    const AnimatorList& getAnimators() const;
     ISceneNode* getParent() const;
     core::vector3d<float> getAbsolutePosition() const;
 
@@ -306,19 +446,69 @@ public:
     glitch::video::CLight* light;  // +304
 };
 
+class MyBillboard;
+
 class CustomSkyBoxSceneNode {
 public:
     void setNightState(bool night);
+    void setSkyColor(glitch::video::SColor c0, glitch::video::SColor c1, glitch::video::SColor c2,
+                     glitch::video::SColor c3, glitch::video::SColor c4);
+    void setCityColor(glitch::video::SColor color);
+
+    char unknown0[300];
+    MyBillboard* sun;   // +300
+    MyBillboard* moon;  // +304
 };
 
 class GS3DStuff {
 public:
     static CustomSkyBoxSceneNode* getSkyBox();
     static glitch::scene::ISceneNode* lightNode;
+    static glitch::scene::ISceneNode* usedLightNode;
+    static CustomSkyBoxSceneNode* skyBox;
+    static glitch::scene::ISceneNode* moonNode;
+    static glitch::scene::CBillboardSceneNode* moonGlow;
+    static glitch::scene::ISceneNode* sunNode;
+    static glitch::scene::CBillboardSceneNode* sunGlow;
+};
+
+class CHudManager {
+public:
+    void retroEffect(float intensity);
+    static CHudManager* s_hudManager;
 };
 
-class IVideoDriver;
-IVideoDriver* GetVideoDriver();
+class Device {
+public:
+    glitch::scene::CSceneManager* getSceneManager() const { return sceneManager; }
+
+private:
+    char unknown0[28];
+    glitch::scene::CSceneManager* sceneManager;  // +28
+};
+
+class Application {
+public:
+    static Application* GetInstance();
+    Device* getDevice() const { return device; }
+
+private:
+    char unknown0[0x179bc];
+    Device* device;  // +0x179bc
+};
+
+extern int gPhonePerf[];
+extern bool gDisableRetroEffect;
+extern bool gUseDynamicLights;
+extern bool gUseCustomLights;
+extern float g_globalMult;
+extern float g_diffMult;
+extern float g_ambMult;
+
+float GetLowResFarPlane();
+glitch::video::IVideoDriver* GetVideoDriver();
+void UpdateSkyEntity(glitch::scene::CSceneManager* scene, MyBillboard* billboard,
+                     glitch::scene::ISceneNode* node, glitch::scene::CBillboardSceneNode* glow);
 
 class Tweak {
 public:
@@ -328,7 +518,7 @@ public:
 // gDayStateInfos holds 12-byte records; +8 points at the duration.
 struct DayStateInfo {
     const char* name;
-    int unknown4;
+    int* start;     // +4
     int* duration;  // +8
 };
 
@@ -402,6 +592,7 @@ public:
     void stateChange();
     void setAmbientLightName(const char* name);
     void adjustTime();
+    void UpdateNeonObjects();
     void UpdateInfo();
 
     static DayTime s_dayTime;
@@ -721,3 +912,188 @@ void DayTime::update(double dt)
         ambientBlendTime = (int)(ambientBlendTime - dt);
     UpdateInfo();
 }
+
+static inline bool isInRange(long long time, int start, int duration)
+{
+    return time >= start && time < start + duration;
+}
+
+static inline float clamp(float value, float low, float high)
+{
+    return value > high ? high : value < low ? low : value;
+}
+
+// Picks the palette for the clock, drives the retro effect, the fog and the sky, and copies the
+// animated sun or moon light into the light the scene uses.
+void DayTime::UpdateInfo()
+{
+    glitch::video::IVideoDriver* driver = GetVideoDriver();
+    long long now = time % 86400000LL;
+    int previousState = state;
+    SkyColors sky;
+    float retro;
+
+    if (isInRange(now, DawnStart, DawnDuration)) {
+        state = 0;
+        float position = (float)(now - DawnStart) / (float)DawnDuration;
+        float ratio = clamp(position, 0.0f, 1.0f);
+        retro = ratio;
+        if (ratio < 0.5f) {
+            ratio = ratio * 2.0f;
+            lerpColor(sky, skyColors[3], skyColors[0], ratio);
+        } else {
+            ratio = (ratio - 0.5f) * 2.0f;
+            lerpColor(sky, skyColors[0], skyColors[1], ratio);
+        }
+    } else if (isInRange(now, DayStart, DayDuration)) {
+        state = 1;
+        sky = skyColors[1];
+        retro = 1.0f;
+    } else if (isInRange(now, DuskStart, DuskDuration)) {
+        state = 2;
+        float position = (float)(now - DuskStart) / (float)DuskDuration;
+        float ratio = clamp(position, 0.0f, 1.0f);
+        retro = 1.0f - ratio;
+        if (ratio < 0.5f) {
+            ratio = ratio * 2.0f;
+            lerpColor(sky, skyColors[1], skyColors[2], ratio);
+        } else {
+            ratio = (ratio - 0.5f) * 2.0f;
+            lerpColor(sky, skyColors[2], skyColors[3], ratio);
+        }
+    } else {
+        state = 3;
+        sky = skyColors[3];
+        retro = 0.0f;
+    }
+
+    if (gDisableRetroEffect)
+        retro = 0.0f;
+    CHudManager::s_hudManager->retroEffect(retro);
+    UpdateNeonObjects();
+
+    stateChanged = state != previousState;
+    if (stateChanged)
+        stateChange();
+
+    CustomSkyBoxSceneNode* skyBox = GS3DStuff::getSkyBox();
+    skyBox->setNightState(state == 3);
+
+    float nearPlane = gPhonePerf[3];
+    float farPlane = GetLowResFarPlane();
+    glitch::core::vector2d<float> fogRange(nearPlane,
+                                           farPlane + (farPlane - nearPlane) * (2.0f / 3.0f));
+    driver->getGlobalMaterialParameters()->setParameter(driver->getFogParameterID(), 0, sky.fog);
+    driver->getGlobalMaterialParameters()->setParameter(driver->getFogParameterID() + 2, 0,
+                                                        fogRange);
+
+    glitch::scene::CSceneManager* scene =
+        Application::GetInstance()->getDevice()->getSceneManager();
+
+    if (gUseDynamicLights && !gUseCustomLights && GS3DStuff::lightNode) {
+        glitch::scene::ISceneNodeAnimator* animator =
+            GS3DStuff::lightNode->getAnimators().first->value;
+        glitch::scene::ITimelineController* timeline = animator->getTimelineController();
+        animator->setCurrentAnimation(gDayStateInfos[state].name);
+        int start = timeline->getStart();
+        int length = timeline->getLength();
+        float ratio;
+        if (state == 3) {
+            if (now < NightStart) {
+                now += 86400000LL;
+                ratio = (float)(now - NightStart) / (float)NightDuration;
+            } else {
+                ratio = (float)(now - NightStart) / (float)NightDuration;
+            }
+        } else {
+            const DayStateInfo* info = gDayStateInfos + state;
+            ratio = (float)(now - *info->start) / (float)*info->duration;
+        }
+        length = start + (int)(length * ratio);
+        timeline->setSpeed(0.0f);
+        timeline->setTime(length);
+        animator->animate(glitch::os::Timer::getTime());
+
+        LightSceneNode* used = (LightSceneNode*)GS3DStuff::usedLightNode;
+        glitch::scene::ISceneNode* environment =
+            GS3DStuff::lightNode->getSceneNodeFromUID("ambient-environment-light");
+        LightSceneNode* ambientLightNode = ambientNode;
+        if (!ambientLightNode)
+            ambientLightNode = (LightSceneNode*)GS3DStuff::lightNode->getSceneNodeFromUID(
+                gDefaultAmbientLightName);
+        const char* directName = state == 3 ? "Direct02-light" : "Direct01-light";
+        LightSceneNode* direct =
+            (LightSceneNode*)GS3DStuff::lightNode->getSceneNodeFromUID(directName);
+        if (!direct)
+            direct = (LightSceneNode*)GS3DStuff::lightNode->getSceneNodeFromUID("Direct01-light");
+
+        boost::intrusive_ptr<glitch::video::CLight> ambientLight(ambientLightNode->light);
+        boost::intrusive_ptr<glitch::video::CLight> directLight(direct->light);
+        boost::intrusive_ptr<glitch::video::CLight> usedLight(used->light);
+        direct->getAbsoluteTransformation();
+
+        glitch::video::SColorf ambient = ambientLight->diffuse;
+        glitch::video::SColorf diffuse = directLight->diffuse;
+        if (useDirectColor) {
+            finalColor = directColor;
+        } else {
+            directColor = diffuse;
+            finalColor = diffuse;
+        }
+        if (doubleDirect) {
+            finalColor.r *= 2.0f;
+            finalColor.g *= 2.0f;
+            finalColor.b *= 2.0f;
+        }
+        if (subtractAmbient) {
+            finalColor.r -= ambient.r;
+            finalColor.g -= ambient.g;
+            finalColor.b -= ambient.b;
+        }
+        glitch::video::SColorf light = finalColor;
+        usedLight->diffuse = light * (g_globalMult * g_diffMult);
+        usedLight->type = 2;
+
+        glitch::core::vector3d<float> direction = direct->getParent()->getAbsolutePosition();
+        direction.normalize();
+        glitch::core::CMatrix4<float> matrix;
+        matrix.makeIdentity();
+        matrix.M[8] = direction.X;
+        matrix.M[9] = direction.Y;
+        matrix.M[10] = direction.Z;
+        used->setAbsoluteTransformation(matrix);
+
+        glitch::video::SColorf color;
+        if (useAmbientColor) {
+            color = ambientColor;
+        } else {
+            float blend = 1.0f;
+            if (ambientBlendTime > 0)
+                blend = 1.0f - ambientBlendTime / 1000.0f;
+            lerpColor(ambient, previousColor, ambient, blend);
+            ambientColor = ambient;
+            color = ambient;
+        }
+        usedLight->ambient = color * (g_globalMult * g_ambMult);
+
+        ambientLightNode->setVisible(false);
+        environment->setVisible(false);
+        direct->setVisible(false);
+    }
+
+    UpdateSkyEntity(scene, GS3DStuff::skyBox->moon, GS3DStuff::moonNode, GS3DStuff::moonGlow);
+    UpdateSkyEntity(scene, GS3DStuff::skyBox->sun, GS3DStuff::sunNode, GS3DStuff::sunGlow);
+    if (GS3DStuff::sunGlow)
+        GS3DStuff::sunGlow->setVisible(false);
+    if (GS3DStuff::moonGlow)
+        GS3DStuff::moonGlow->setVisible(false);
+
+    if (gUseDynamicLights && skyBox) {
+        skyBox->setSkyColor(sky.gradient[0], sky.gradient[1], sky.gradient[2], sky.gradient[3],
+                            sky.gradient[4]);
+        if (state == 3)
+            skyBox->setCityColor(glitch::video::SColor(255, 255, 255, 255));
+        else
+            skyBox->setCityColor(sky.sun);
+    }
+}
```

## Round 21 (r21-d20)

(This was measured with the version of the unit in commit 7e972f4d.) The saved form still compiles to 2332 of 2332 bytes, and the operands of four
products differ. The dumps show the cause: copy propagation puts the lower SSA number first when it replaces an operand.

| Product | Here | Retail needs |
| --- | --- | --- |
| diffuse green | scale 215, colour 268 (359 before PRE) | a colour number below 215 |
| ambient red | scale 239, colour 361 | a colour number below 239 |
| ambient green | scale 239, colour 92 | a colour number above 239 |
| ambient blue | scale 239, colour 174 | a colour number above 239 |

The colour numbers come from scalar replacement, which reuses released numbers, so any change in the number of temporaries before that pass moves them.
The form must create the scalars of `light` and `color` in another order or number. Removing the copies `light` and `color` is
the first idea to try. Its result cannot be predicted from the dumps. Attempts: 6, unchanged.

Free recheck 2026-12-25 (not counted): the diff in this note (form 6) in today's `tu-day-time`: 2320/2332 bytes, 841 differing bytes.

## Round 29 (r29-w5, attempts 7 and 8, parked)

| Form | Size | Change |
| --- | --- | --- |
| 7 | 2332 | Boost's constructor `intrusive_ptr(T* p, bool add_ref = true)` with `px != 0 && add_ref` |
| 8 | 2332 | `CLight` with a reference count base and `grab()` |

Both give the bytes of form 6. Reason: GCC cleans an inline function before it inlines it, so temporaries inside the callee never reach this function.
Only names at the call boundary do (arguments, the returned value).

The mechanism is now known in full. Early scalar replacement takes SSA numbers from a stack of released ones. First it numbers the PHI nodes of `color`
in the order a, b, g, r, then the scalars in dominator order: `diffuse` a, b, g, r, then `light` a, b, g, r. In form 6 the stack holds, in the order of use:

    175 174 92 | 361 271 272 262 263 240 248 359 358 333 222 332 353 186 352 351 344 342 | new numbers

- The first three come from forwprop: the two string temporaries of `directName` and the `!gUseCustomLights` temporary. The rest come from ccp, the last statement of the
  function first: `&SColor(255, ...)`, two each for `moonGlow` and `sunGlow`, the bases of `ambientLightNode` and `direct`, `&color`, `&matrix`, `&matrix.M[0]`, the base of `used`.
- Ambient: the scale has number 239. The PHI nodes need b and g above it and r below it. Now b = 174, g = 92, r = 361, the exact opposite.
  Three more forwprop releases after `directName` in block order would do it, if the ones for b and g have numbers above 239. Then r gets 175.
  Numbers above 239 belong to code after the ambient product (the `setVisible` calls, the sun and moon glow tests, the sky colours) or to values an inlined function returns.
- Diffuse: PRE replaces the three loads of `finalColor` by new names. Red and blue are above the scale's 215 as in retail. Green gets 268 and needs a number below
  215. The number used just before it is 69, so a shift by one place is enough.

So retail has a few more temporaries that forwprop removes, late in the function. What they are is not known. Attempts: 8.
