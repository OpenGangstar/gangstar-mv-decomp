// DayTime.cpp: one source for the retail translation unit DayTime.cpp (STT_FILE #12298, retail
// path Game/Gangstar/DayTime.cpp), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It
// merges the former per-function units DayTimeLerpByteColor.cpp ... DayTimeSetAmbientLightName.cpp
// and the pool units DayTimeInit.cpp, DayTimeDestructor.cpp and DayTimeDeinit.cpp on one class
// view. Functions appear in retail address order.
//
// Reconstructed from Miami retail assembly. FromHexa follows gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984; the WCH MIT notice is retained at
// src/game/world/WCH-LICENSE.txt. Offsets are those of the retail loads and stores; no complete
// object size is claimed.

extern "C" int printf(const char* format, ...);
extern "C" int sprintf(char* buffer, const char* format, ...);
extern "C" char* strstr(const char* haystack, const char* needle);
extern "C" void* memset(void* destination, int value, unsigned int size);

namespace boost {
template <bool B, class T> struct enable_if_c { typedef T type; };
template <class T> struct enable_if_c<false, T> {};
template <class Cond, class T> struct enable_if : enable_if_c<Cond::value, T> {};
}  // namespace boost

namespace glitch {
namespace os {
class Timer {
public:
    static unsigned int getTime();
};
}  // namespace os
}


namespace glitch {
namespace core {
template <typename T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T>& operator*=(const T value)
    {
        X *= value;
        Y *= value;
        Z *= value;
        return *this;
    }
    vector3d<T>& normalize();
    T X;
    T Y;
    T Z;
};

template <class T> struct vector2d {
    vector2d(T x, T y) : X(x), Y(y) {}
    T X;
    T Y;
};

template <class T> class CMatrix4 {
public:
    CMatrix4() { memset(M, 0, sizeof(M)); }
    void makeIdentity()
    {
        memset(M, 0, sizeof(M));
        definitelyIdentity = false;
        M[0] = 1.0f;
        M[5] = 1.0f;
        M[10] = 1.0f;
        M[15] = 1.0f;
    }
    T M[16];
    bool definitelyIdentity;  // +64
};

template <typename T>
struct dimension2d {
    dimension2d(T width, T height) : Width(width), Height(height) {}
    dimension2d<T> operator*(const T scale) const
    {
        return dimension2d<T>(Width * scale, Height * scale);
    }
    T Width;
    T Height;
};
}
}

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

namespace glitch {
namespace memory {
extern void* Matrix4Pool;
}
namespace video {
// glitch::video::SColor interpolates byte 3 (alpha) first, then bytes 0..2.
struct SColor {
    SColor() {}
    SColor(unsigned char r, unsigned char g, unsigned char b, unsigned char a)
        : c0(r), c1(g), c2(b), alpha(a) {}
    unsigned char c0;
    unsigned char c1;
    unsigned char c2;
    unsigned char alpha;
};

struct SColorf {
    SColorf() : r(0.0f), g(0.0f), b(0.0f), a(1.0f) {}
    SColorf(float red, float green, float blue, float alpha)
        : r(red), g(green), b(blue), a(alpha) {}
    SColorf operator*(float f) const { return SColorf(r * f, g * f, b * f, a); }
    float r;
    float g;
    float b;
    float a;
};

class CLight {
public:
    ~CLight()
    {
        if (!ownsMatrix) {
            void* block = matrix;
            *(void**)block = memory::Matrix4Pool;
            memory::Matrix4Pool = block;
        }
        matrix = 0;
    }
    int referenceCount;
    SColorf ambient;   // +4
    SColorf diffuse;   // +20
    char unknown36[44];
    void* matrix;      // +80
    bool ownsMatrix;   // +84
    char unknown85[3];
    unsigned short type;  // +88
};

inline void intrusive_ptr_add_ref(CLight* light) { ++light->referenceCount; }
inline void intrusive_ptr_release(CLight* light)
{
    if (--light->referenceCount == 0)
        delete light;
}

class CGlobalMaterialParameterManager;

namespace detail {
template <class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

namespace globalmaterialparametermanager {
struct SEmptyBase;
}

template <class TMaterial, class THeader>
class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T& value);
};
}  // namespace detail

typedef detail::IMaterialParameters<CGlobalMaterialParameterManager,
                                    detail::globalmaterialparametermanager::SEmptyBase>
    GlobalMaterialParameters;

class IVideoDriver {
public:
    GlobalMaterialParameters* getGlobalMaterialParameters() const { return globalParameters; }
    unsigned short getFogParameterID() const { return fogParameterID; }

private:
    char unknown0[228];
    GlobalMaterialParameters* globalParameters;  // +228
    char unknown232[18];
    unsigned short fogParameterID;               // +250: fog colour, then fog range
};
}  // namespace video

namespace scene {
class ITimelineController {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void setTime(int time);             // slot 3
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual int getClipLength(int clip);        // slot 10
    virtual int getStart() const;               // slot 11
    virtual void slot12();
    virtual int getLength() const;              // slot 13
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void setSpeed(float speed);         // slot 18
};

class ISceneNodeAnimator {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void setCurrentAnimation(const char* name);       // slot 13
    virtual int getClipIndex(const char* name);              // slot 14
    virtual void slot15();
    virtual void slot16();
    virtual ITimelineController* getTimelineController();      // slot 17
    virtual void slot18();
    virtual void slot19();
    virtual void animate(unsigned int time);                   // slot 20
};

struct AnimatorNode {
    AnimatorNode* next;
    AnimatorNode* previous;
    ISceneNodeAnimator* value;  // +8
};

struct AnimatorList {
    AnimatorNode* first;
};

// Links of the intrusive child list; a node's own hook follows its vtable pointer.
struct SceneNodeListHook {
    SceneNodeListHook* next;
    SceneNodeListHook* prev;
};

class ISceneNode;

// The slots are those of the retail calls; the unused ones are placeholders.
class ISceneNodeBase {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual const char* getName() const;          // +0x24
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;  // +0x38
    virtual void setAbsoluteTransformation(core::CMatrix4<float>& matrix);    // +0x3c
    virtual void slot16();
    virtual void slot17();
    virtual void setVisible(bool visible);        // +0x48
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child);     // +0x5c
    virtual void slot24();
    virtual void slot25();
    virtual void remove();                        // +0x68
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual const core::vector3d<float>& getScale() const;  // +0x90
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void setPosition(const core::vector3d<float>& position);  // +0xa4
};

class SceneNodeIterator {
public:
    explicit SceneNodeIterator(SceneNodeListHook* hook) : node(hook) {}
    ISceneNode& operator*() const;
    SceneNodeIterator& operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator!=(const SceneNodeIterator& other) const { return node != other.node; }

    SceneNodeListHook* node;
};

class SceneNodeList {
public:
    SceneNodeIterator begin() { return SceneNodeIterator(root.next); }
    SceneNodeIterator end() { return SceneNodeIterator(&root); }

    SceneNodeListHook root;
};

class ISceneNode : public ISceneNodeBase, public SceneNodeListHook {
public:
    ISceneNode* getSceneNodeFromUID(const char* uid);
    const AnimatorList& getAnimators() const;
    ISceneNode* getParent() const;
    core::vector3d<float> getAbsolutePosition() const;

    unsigned char unknown12[232];
    SceneNodeList children;                       // +244
};

inline ISceneNode& SceneNodeIterator::operator*() const
{
    return *static_cast<ISceneNode*>(node);
}

class BillboardPrimaryBase {
public:
    virtual void primarySlot0();
    virtual void primarySlot1();
    virtual void setSize(const core::dimension2d<float>& size);         // slot 2
};

class CBillboardSceneNode : public BillboardPrimaryBase, public ISceneNode {
};

class CSceneManager {
public:
    ISceneNode* getSkyParent() const { return skyParent; }
private:
    unsigned char unknown0[0xe4];
    ISceneNode* skyParent;   // +0xe4
};
}  // namespace scene
}  // namespace glitch

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    T* get() const { return px; }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    T* operator->() const { return px; }

private:
    T* px;
};
}  // namespace boost

// glf::color_argb interpolates bytes 0..3 in order.
namespace glf {
struct color_argb {
    unsigned char c0;
    unsigned char c1;
    unsigned char c2;
    unsigned char c3;
};

struct Calendar {
    int year;        // +0
    int unknown4;
    int hour;        // +8
    int minute;      // +12
    int second;      // +16
    int millisecond; // +20
    int day;         // +24
    int month;       // +28
    int weekDay;     // +32
};
}  // namespace glf

namespace glitch { class IReferenceCounted { public: void grab() const { ++referenceCount; } void drop() const; private: virtual void f0(); mutable int referenceCount; }; }
struct NeonMaterialInfo {
    short type;                    // +0
    unsigned short flags;          // +2
};

struct BatchSegment {
    int unknown0;
    int material;                  // +4
    unsigned char unknown8[32 - 8];
    bool visible;                  // +32
    unsigned char unknown33[44 - 33];
    NeonMaterialInfo* info;        // +44
};

class SegmentIterator {
public:
    SegmentIterator(char* segment, int stride) : segment(segment), stride(stride) {}
    BatchSegment& operator*() const { return *reinterpret_cast<BatchSegment*>(segment); }
    SegmentIterator& operator++()
    {
        segment += stride;
        return *this;
    }
    bool operator!=(const SegmentIterator& other) const { return segment != other.segment; }

private:
    char* segment;
    int stride;
};

// Reference-counted batch mesh; segments are segmentStride bytes apart. The class view is inferred
// from the offsets this unit reads.
class BatchMesh : public glitch::IReferenceCounted {
public:
    SegmentIterator begin() const { return SegmentIterator(segmentsBegin, segmentStride); }
    SegmentIterator end() const { return SegmentIterator(segmentsEnd, segmentStride); }

    char* segmentsBegin;           // +8
    char* segmentsEnd;             // +12
    unsigned char unknown16[96];
    int segmentStride;             // +112
};

// A second view of the same mesh. Retail loads the stride and the end pointer again inside the
// segment loop and does not reuse the values loaded before it, which needs two different member
// declarations. The names and the split are inferred.
struct SSegmentPool {
    unsigned char unknown0[8];
    char* entries;                             // +8
    char* entriesEnd;                          // +12
    unsigned char unknown16[96];
    int stride;                                // +112
};
inline NeonMaterialInfo* getSegmentInfo(BatchMesh* mesh, const BatchSegment* segment)
{
    SSegmentPool* pool = reinterpret_cast<SSegmentPool*>(mesh);
    return reinterpret_cast<BatchSegment*>(pool->entries + pool->stride * segment->material)->info;
}
inline SegmentIterator getSegmentsEnd(BatchMesh* mesh, int stride)
{
    return SegmentIterator(reinterpret_cast<SSegmentPool*>(mesh)->entriesEnd, stride);
}
inline void intrusive_ptr_add_ref(BatchMesh* object) { object->grab(); }
inline void intrusive_ptr_release(BatchMesh* object) { object->drop(); }

class LightSceneNode : public glitch::scene::ISceneNode {
public:
    char unknown252[52];
    glitch::video::CLight* light;  // +304
};

class MyBillboard;

class CustomSkyBoxSceneNode {
public:
    void setNightState(bool night);
    void setSkyColor(glitch::video::SColor c0, glitch::video::SColor c1, glitch::video::SColor c2,
                     glitch::video::SColor c3, glitch::video::SColor c4);
    void setCityColor(glitch::video::SColor color);

    char unknown0[300];
    MyBillboard* sun;   // +300
    MyBillboard* moon;  // +304
};

class GS3DStuff {
public:
    static CustomSkyBoxSceneNode* getSkyBox();
    static glitch::scene::ISceneNode* lightNode;
    static BatchMesh* s_batchMesh;
    static glitch::scene::ISceneNode* usedLightNode;
    static CustomSkyBoxSceneNode* skyBox;
    static glitch::scene::ISceneNode* moonNode;
    static glitch::scene::CBillboardSceneNode* moonGlow;
    static glitch::scene::ISceneNode* sunNode;
    static glitch::scene::CBillboardSceneNode* sunGlow;
};

class CHudManager {
public:
    void retroEffect(float intensity);
    static CHudManager* s_hudManager;
};

class Device {
public:
    glitch::scene::CSceneManager* getSceneManager() const { return sceneManager; }

private:
    char unknown0[28];
    glitch::scene::CSceneManager* sceneManager;  // +28
};

class Application {
public:
    static Application* GetInstance();
    Device* getDevice() const { return device; }

private:
    char unknown0[0x179bc];
    Device* device;  // +0x179bc
};

extern int gPhonePerf[];
extern bool gUseDynamicLights;
extern bool gUseCustomLights;

float GetLowResFarPlane();
glitch::video::IVideoDriver* GetVideoDriver();
void UpdateSkyEntity(glitch::scene::CSceneManager* scene, MyBillboard* billboard,
                     glitch::scene::ISceneNode* node, glitch::scene::CBillboardSceneNode* glow);

class Tweak {
public:
    virtual ~Tweak();
};

// gDayStateInfos holds 12-byte records; +8 points at the duration.
struct DayStateInfo {
    const char* name;
    int* start;     // +4
    int* duration;  // +8
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double dt) = 0;
};

// The destructor is DayTime's key function, so this file also emits _ZTV7DayTime (D1, D0,
// update). The inline IUpdatable base destructor and vtable come along as weak definitions.
class DayTime : public IUpdatable {
public:
    enum State {};

    struct SkyColors {
        void set(const glitch::video::SColor& c0, const glitch::video::SColor& c1,
                 const glitch::video::SColor& c2, const glitch::video::SColor& c3,
                 const glitch::video::SColor& c4, const glitch::video::SColor& sunColor,
                 const glitch::video::SColor& fogColor, float a, float b, float c)
        {
            gradient[0] = c0;
            gradient[1] = c1;
            gradient[2] = c2;
            gradient[3] = c3;
            gradient[4] = c4;
            sun = sunColor;
            fog = fogColor;
            value28 = a;
            value32 = b;
            value36 = c;
        }
        glitch::video::SColor gradient[5];  // +0
        glitch::video::SColor sun;          // +20
        glitch::video::SColor fog;          // +24
        float value28;                      // +28
        float value32;                      // +32
        float value36;                      // +36
    };

    // The four key palettes, one per DayTime state. The constructor writes the skyColors array
    // through this view: one shared base pointer, stored from night down to dawn.
    struct SkyTable {
        SkyColors dawn;
        SkyColors day;
        SkyColors dusk;
        SkyColors night;
    };

    DayTime();
    virtual ~DayTime();
    virtual void update(double dt);

    static void init();
    static void deinit();
    void setTime(int hour, int minute);
    int getHour() const;
    void getTime(glf::Calendar& calendar) const;
    float getTime() const;
    bool TestTime(int hour, int minute) const;
    int getStateDuration(State state) const;
    void stateChange();
    void setAmbientLightName(const char* name);
    void adjustTime();
    void UpdateNeonObjects();
    // These predicates are inferred: retail keeps only their inlined code, which fixes the operand
    // order of the light colour products and the order of the two "Direct0N-light" strings.
    bool isNight() const { return state == 3; }
    bool isSunLit() const { return state != 3; }
    bool isAmbientBlending() const { return ambientBlendTime > 0; }
    void UpdateInfo();

    static DayTime s_dayTime;
    // Times in milliseconds.
    static const int OneMs;
    static const int OneSec;
    static const int OneMin;
    static const int OneHour;
    static const int OneDay;
    static const int SecondsPerDay;
    static const int Noon;
    static const int Midnight;
    static float StartTime;
    static int DawnStart;
    static int DawnDuration;
    static int DuskStart;
    static int DuskDuration;
    static int DayStart;
    static int DayDuration;
    static int NightStart;
    static int NightDuration;

private:
    int state;                              // +4
    long long time;                         // +8: clock in milliseconds
    long long previousTime;                 // +16
    float timeScale;                        // +24
    bool paused;                            // +28
    bool stateChanged;                      // +29
    unsigned char unknown30[6];
    int currentHour;                        // +36
    bool useFixedHour;                      // +40
    float fixedHour;                        // +44
    bool useAmbientColor;                   // +48
    glitch::video::SColorf ambientColor;    // +52
    bool useDirectColor;                    // +68
    glitch::video::SColorf directColor;     // +72
    glitch::video::SColorf finalColor;      // +88
    bool doubleDirect;                      // +104
    bool subtractAmbient;                   // +105
    float value108;                         // +108
    SkyColors skyColors[4];                 // +112: dawn, day, dusk, night
    LightSceneNode* ambientNode;            // +272
    int ambientBlendTime;                   // +276: countdown in milliseconds
    glitch::video::SColorf previousColor;   // +280
};

// This unit is built without per-object data sections, as in retail, so the default section name of
// a string that has its own .rodata row is spelled out. Retail merged this one into the pool of
// another file.
static const char neonPrefix[] __attribute__((section(".rodata._ZL10neonPrefix"))) = "neon_";

// The start and duration of each state, in retail .bss order before s_dayTime, whose constructor
// and exit-time destructor the static initializer registers.
int DayTime::DawnStart;
int DayTime::DawnDuration;
int DayTime::DuskStart;
int DayTime::DuskDuration;
int DayTime::DayStart;
int DayTime::DayDuration;
int DayTime::NightStart;
int DayTime::NightDuration;
DayTime DayTime::s_dayTime;

bool gDisableRetroEffect;
Tweak* gNeonTweaks;
Tweak* g_dayTweak;
Tweak* g_tweaks[4];
Tweak* g_dayTweak2;
int gPatternLength;
signed char* gPattern;

// The other globals have their own retail rows, so the default section name of each is spelled out
// for the same reason as neonPrefix.
#define DATA_SECTION(name) __attribute__((section(".data." #name)))
#define RODATA_SECTION(name) __attribute__((section(".rodata." #name)))

const int DayTime::OneMs RODATA_SECTION(_ZN7DayTime5OneMsE) = 1;
const int DayTime::OneSec RODATA_SECTION(_ZN7DayTime6OneSecE) = 1000;
const int DayTime::OneMin RODATA_SECTION(_ZN7DayTime6OneMinE) = 60000;
const int DayTime::OneHour RODATA_SECTION(_ZN7DayTime7OneHourE) = 3600000;
const int DayTime::OneDay RODATA_SECTION(_ZN7DayTime6OneDayE) = 86400000;
// Retail holds 720000 here, not 86400.
const int DayTime::SecondsPerDay RODATA_SECTION(_ZN7DayTime13SecondsPerDayE) = 720000;
const int DayTime::Noon RODATA_SECTION(_ZN7DayTime4NoonE) = 43200000;
const int DayTime::Midnight RODATA_SECTION(_ZN7DayTime8MidnightE) = 0;

// Hours of the day.
float DayTime::StartTime DATA_SECTION(_ZN7DayTime9StartTimeE) = 3.0f;
float g_globalMult DATA_SECTION(g_globalMult) = 1.0f;
float g_diffMult DATA_SECTION(g_diffMult) = 1.0f;
float g_ambMult DATA_SECTION(g_ambMult) = 1.0f;
float gStartShowingNeonTime DATA_SECTION(gStartShowingNeonTime) = 18.0f;
float gStartHidingNeonTime DATA_SECTION(gStartHidingNeonTime) = 5.0f;
float gNeonTransition DATA_SECTION(gNeonTransition) = 1.0f;
const char* gDefaultAmbientLightName DATA_SECTION(gDefaultAmbientLightName) = "sunny-light";
DayStateInfo gDayStateInfos[4] DATA_SECTION(gDayStateInfos) = {
    {"dawn", &DayTime::DawnStart, &DayTime::DawnDuration},
    {"day", &DayTime::DayStart, &DayTime::DayDuration},
    {"dusk", &DayTime::DuskStart, &DayTime::DuskDuration},
    {"night", &DayTime::NightStart, &DayTime::NightDuration},
};

// Byte channels: (unsigned char)(from + t * (to - from)) via soft float.
static inline unsigned char lerpByte(unsigned char from, unsigned char to, float t)
{
    return (unsigned char)(from + t * (to - from));
}

static inline float lerpValue(float from, float to, float t)
{
    return from + t * (to - from);
}

void lerpColor(glitch::video::SColor& out, const glitch::video::SColor& from,
               const glitch::video::SColor& to, float t)
{
    out.alpha = lerpByte(from.alpha, to.alpha, t);
    out.c0 = lerpByte(from.c0, to.c0, t);
    out.c1 = lerpByte(from.c1, to.c1, t);
    out.c2 = lerpByte(from.c2, to.c2, t);
}

void lerpColor(glitch::video::SColorf& out, const glitch::video::SColorf& from,
               const glitch::video::SColorf& to, float t)
{
    out.a = lerpValue(from.a, to.a, t);
    out.r = lerpValue(from.r, to.r, t);
    out.g = lerpValue(from.g, to.g, t);
    out.b = lerpValue(from.b, to.b, t);
}

void lerpColor(glf::color_argb& out, const glf::color_argb& from,
               const glf::color_argb& to, float t)
{
    out.c0 = lerpByte(from.c0, to.c0, t);
    out.c1 = lerpByte(from.c1, to.c1, t);
    out.c2 = lerpByte(from.c2, to.c2, t);
    out.c3 = lerpByte(from.c3, to.c3, t);
}

// Five gradient colours, two further SColor values, then three floats.
void lerpColor(DayTime::SkyColors& out, const DayTime::SkyColors& from,
               const DayTime::SkyColors& to, float t)
{
    for (int i = 0; i < 5; ++i)
        lerpColor(out.gradient[i], from.gradient[i], to.gradient[i], t);
    lerpColor(out.sun, from.sun, to.sun, t);
    lerpColor(out.fog, from.fog, to.fog, t);
    out.value28 = lerpValue(from.value28, to.value28, t);
    out.value32 = lerpValue(from.value32, to.value32, t);
    out.value36 = lerpValue(from.value36, to.value36, t);
}

// Unpacks a 0xAARRGGBB value into byte order R, G, B, A. The byte-aligned four-byte colour is
// returned in r0, so GCC builds it in a stack slot and reassembles it byte by byte.
glitch::video::SColor FromHexa(unsigned int value)
{
    return glitch::video::SColor(value >> 16, value >> 8, value, value >> 24);
}

DayTime::DayTime()
{
    time = 43200000;
    previousTime = 43199999;
    ambientBlendTime = 0;
    ambientNode = 0;
    timeScale = 1.0f;
    fixedHour = 0.0f;
    useFixedHour = false;
    useAmbientColor = false;
    useDirectColor = false;
    doubleDirect = true;
    subtractAmbient = true;
    paused = false;
    for (int i = 0; i < 4; ++i)
        g_tweaks[i] = 0;
    g_dayTweak = 0;
    StartTime = 3.0f;
    value108 = -110.0f;

    SkyColors night, dusk, day, dawn;
    dawn.set(FromHexa(0xffa581be), FromHexa(0xffb08787), FromHexa(0xfff9cbaf),
             FromHexa(0xfff2e6b6), FromHexa(0), FromHexa(0xffbd9fa2), FromHexa(0xfff5bcbc),
             1.0f, 1.0f, 35000.0f);
    day.set(FromHexa(0xff3b4fa3), FromHexa(0xff8ac5dd), FromHexa(0x92fadfcd),
            FromHexa(0x96f6e7e7), FromHexa(0), FromHexa(0xffffffff), FromHexa(0xffedffff),
            1.0f, 1.0f, 50000.0f);
    dusk.set(FromHexa(0xff544769), FromHexa(0xffbc8269), FromHexa(0xffffde8a),
             FromHexa(0x96ffffff), FromHexa(0), FromHexa(0xffddc09a), FromHexa(0xffe0ba93),
             1.0f, 1.0f, 50000.0f);
    night.set(FromHexa(0xff00113f), FromHexa(0xff00003b), FromHexa(0xff1a2d53),
              FromHexa(0xff3a576f), FromHexa(0), FromHexa(0xff3b3b5c), FromHexa(0xff212136),
              1.0f, 1.0f, 50000.0f);

    SkyTable* table = (SkyTable*)skyColors;
    table->night = night;
    table->dusk = dusk;
    table->day = day;
    table->dawn = dawn;
}

DayTime::~DayTime()
{
}

void DayTime::init()
{
    s_dayTime.currentHour = -1;
}

// Destroys the day-time tweak panels and clears the ambient light node.
void DayTime::deinit()
{
    for (int i = 0; i < 4; ++i) {
        delete g_tweaks[i];
        g_tweaks[i] = 0;
    }
    delete g_dayTweak2;
    g_dayTweak2 = 0;
    delete g_dayTweak;
    g_dayTweak = 0;
    delete gNeonTweaks;
    gNeonTweaks = 0;
    s_dayTime.ambientNode = 0;
}

void DayTime::setTime(int hour, int minute)
{
    time = (hour % 24) * 3600000 + (minute % 60) * 60000;
}

int DayTime::getHour() const
{
    return (time % 86400000LL) / 3600000LL;
}

void DayTime::getTime(glf::Calendar& calendar) const
{
    calendar.year = 0;
    calendar.day = 0;
    calendar.month = 0;
    calendar.weekDay = 0;
    calendar.hour = getHour();
    calendar.minute = (time % 3600000LL) / 60000LL;
    calendar.second = (time % 60000LL) / 1000LL;
    calendar.millisecond = time % 1000LL;
}

float DayTime::getTime() const
{
    return (float)(time % 86400000LL) / 3600000.0f;
}

bool DayTime::TestTime(int hour, int minute) const
{
    long long value = ((hour + minute / 60) % 24) * 3600000 + (minute % 60) * 60000;
    return previousTime <= value && value <= time;
}

bool IsNeonVisible(int& index)
{
    int visible = gPattern[index % gPatternLength];
    ++index;
    return visible != 0;
}

int DayTime::getStateDuration(State state) const
{
    return *gDayStateInfos[state].duration;
}

void DayTime::stateChange()
{
    CustomSkyBoxSceneNode* skyBox = GS3DStuff::getSkyBox();
    GetVideoDriver();
    skyBox->setNightState(state == 3);
}

// True during the `duration` milliseconds after `start`. The helper is inferred: only its inlined
// code is left in retail.
static inline bool isInRange(long long time, int start, int duration)
{
    return time >= start && time < start + duration;
}

// Picks the neon blink pattern for the time of day. The signs light up in five steps during
// gNeonTransition hours after gStartShowingNeonTime and go out the same way after
// gStartHidingNeonTime. A new pattern refreshes the visibility of every neon segment.
void DayTime::UpdateNeonObjects()
{
    static signed char sProgressivePattern[6][5] = {
        {0, 0, 0, 0, 0},
        {1, 0, 0, 0, 0},
        {1, 0, 1, 0, 0},
        {1, 0, 1, 0, 1},
        {1, 0, 1, 1, 1},
        {1, 1, 1, 1, 1},
    };

    Application::GetInstance();
    const long long now = time % 86400000;
    const int showStart = (int)(gStartShowingNeonTime * 3600000.0f);
    const float hideTime = gStartHidingNeonTime;
    const int duration = (int)(gNeonTransition * 3600000.0f);
    int level;
    if (isInRange(now, showStart, duration)) {
        level = (int)((float)(now - showStart) / (float)duration * 5.0f) + 1;
    } else {
        const int hideStart = (int)(hideTime * 3600000.0f);
        const int hideEnd = hideStart + duration;
        if (isInRange(now, hideStart, duration))
            level = 4 - (int)((float)(now - hideStart) / (float)duration * 5.0f);
        else if (now > hideEnd && now < showStart)
            level = 0;
        else
            level = 5;
    }
    const unsigned int pattern = level;
    if (currentHour != pattern) {
        gPattern = sProgressivePattern[pattern];
        gPatternLength = 5;
        boost::intrusive_ptr<BatchMesh> mesh(GS3DStuff::s_batchMesh);
        int index = 0;
        // The end iterator is refreshed after every segment. The order of the two iterators and the
        // separate type tests are inferred from retail's compare order and register choice.
        SegmentIterator end = mesh->end();
        SegmentIterator it = mesh->begin();
        for (; it != end; ++it, end = getSegmentsEnd(mesh.get(), mesh->segmentStride)) {
            BatchSegment* segment = &*it;
            NeonMaterialInfo* info = getSegmentInfo(mesh.get(), segment);
            if (!info)
                continue;
            if (info->type != 8) {
                if (info->type != 7)
                    continue;
            }
            if (!(info->flags & 16))
                segment->visible = IsNeonVisible(index);
        }
        currentHour = level;
    }
}

// Shows or hides every "neon_" child node according to the neon pattern and searches the other
// children recursively.
void ParseSceneNodeList(glitch::scene::ISceneNode& node, int& neonState)
{
    for (glitch::scene::SceneNodeIterator it = node.children.begin(); it != node.children.end();
         ++it) {
        glitch::scene::ISceneNode* child = &*it;
        if (strstr(child->getName(), neonPrefix))
            child->setVisible(IsNeonVisible(neonState));
        else
            ParseSceneNodeList(*child, neonState);
    }
}

// Spreads the four day states over 24 hours in proportion to the lengths of their light
// animation clips, starting at StartTime.
void DayTime::adjustTime()
{
    glitch::scene::ISceneNodeAnimator* animator = GS3DStuff::lightNode->getAnimators().first->value;
    glitch::scene::ITimelineController* timeline = animator->getTimelineController();
    long long lengths[4] = {0};
    long long total = 0;
    int start = 0;
    // The null test and the message are inferred. GCC removes both, because the animator was used
    // above, but only after it has estimated the branches: the first loop then counts for a little
    // less than the second one, which gives the loop end of the second loop retail's r8.
    if (animator) {
        for (int i = 0; i < 4; ++i) {
            int clip = animator->getClipIndex(gDayStateInfos[i].name);
            lengths[i] = timeline->getClipLength(clip);
            total += lengths[i];
        }
        start = (long long)(StartTime * 3600000.0f) % 86400000LL;
    } else {
        printf("no light animator\n");
    }
    for (int i = 0; i < 4; ++i) {
        *gDayStateInfos[i].start = start;
        *gDayStateInfos[i].duration = lengths[i] * 86400000LL / total;
        start += *gDayStateInfos[i].duration;
    }
}

class MyBillboard : public glitch::scene::BillboardPrimaryBase, public glitch::scene::ISceneNode {
public:
    unsigned char unknown100[0x1e8 - 0x100];
    glitch::core::dimension2d<float> baseSize;   // +0x1e8
    glitch::core::vector3d<float> offset;        // +0x1f0
};

// Places a sky entity 1000 units from the origin, in the direction of the anchor's parent. The
// billboard node is reparented under the sky parent when needed. MyBillboard keeps the direction
// as its offset and is scaled with the parent. Slot names are inferred from use.
void UpdateSkyEntity(glitch::scene::CSceneManager* sceneManager, MyBillboard* billboard,
                     glitch::scene::ISceneNode* anchor,
                     glitch::scene::CBillboardSceneNode* billboardNode)
{
    if (anchor && anchor->getParent()) {
        glitch::core::vector3d<float> position = anchor->getParent()->getAbsolutePosition();
        const float scale = anchor->getParent()->getScale().X;
        position.normalize();
        position *= 1000.0f;

        glitch::scene::ISceneNode* skyParent = sceneManager->getSkyParent();
        if (billboardNode) {
            glitch::scene::ISceneNode* node = billboardNode;
            if (node->getParent() != skyParent) {
                node->remove();
                skyParent->addChild(node);
            }
            node->setPosition(position);
        }

        const glitch::core::vector3d<float> origin = sceneManager->getSkyParent()->getAbsolutePosition();
        if (billboard) {
            billboard->offset = position;
            position = position + origin;
            billboard->setPosition(position);
            billboard->setSize(billboard->baseSize * scale);
        }
    }
}

// Selects the ambient light scene node "<name>-light" (falling back to the default ambient
// light), captures the previous light's colour as the blend start and restarts the 1000 ms
// ambient blend.
void DayTime::setAmbientLightName(const char* name)
{
    char uid[64];
    sprintf(uid, "%s-light", name);
    LightSceneNode* node = (LightSceneNode*)GS3DStuff::lightNode->getSceneNodeFromUID(uid);
    if (!node)
        node = (LightSceneNode*)GS3DStuff::lightNode->getSceneNodeFromUID(gDefaultAmbientLightName);
    if (ambientNode != node) {
        if (ambientNode)
            previousColor = boost::intrusive_ptr<glitch::video::CLight>(ambientNode->light)->diffuse;
        ambientBlendTime = 1000;
        ambientNode = node;
    }
}

static inline float clamp(float value, float low, float high)
{
    return value > high ? high : value < low ? low : value;
}

// Inferred from the operand order of the diffuse colour products.
static inline float getDiffuseScale()
{
    return g_globalMult * g_diffMult;
}

// Picks the palette for the clock, drives the retro effect, the fog and the sky, and copies the
// animated sun or moon light into the light the scene uses.
void DayTime::UpdateInfo()
{
    glitch::video::IVideoDriver* driver = GetVideoDriver();
    long long now = time % 86400000LL;
    int previousState = state;
    SkyColors sky;
    float retro;

    if (isInRange(now, DawnStart, DawnDuration)) {
        state = 0;
        float position = (float)(now - DawnStart) / (float)DawnDuration;
        float ratio = clamp(position, 0.0f, 1.0f);
        retro = ratio;
        if (ratio < 0.5f) {
            ratio = ratio * 2.0f;
            lerpColor(sky, skyColors[3], skyColors[0], ratio);
        } else {
            ratio = (ratio - 0.5f) * 2.0f;
            lerpColor(sky, skyColors[0], skyColors[1], ratio);
        }
    } else if (isInRange(now, DayStart, DayDuration)) {
        state = 1;
        sky = skyColors[1];
        retro = 1.0f;
    } else if (isInRange(now, DuskStart, DuskDuration)) {
        state = 2;
        float position = (float)(now - DuskStart) / (float)DuskDuration;
        float ratio = clamp(position, 0.0f, 1.0f);
        retro = 1.0f - ratio;
        if (ratio < 0.5f) {
            ratio = ratio * 2.0f;
            lerpColor(sky, skyColors[1], skyColors[2], ratio);
        } else {
            ratio = (ratio - 0.5f) * 2.0f;
            lerpColor(sky, skyColors[2], skyColors[3], ratio);
        }
    } else {
        state = 3;
        sky = skyColors[3];
        retro = 0.0f;
    }

    if (gDisableRetroEffect)
        retro = 0.0f;
    CHudManager::s_hudManager->retroEffect(retro);
    UpdateNeonObjects();

    stateChanged = state != previousState;
    if (stateChanged)
        stateChange();

    CustomSkyBoxSceneNode* skyBox = GS3DStuff::getSkyBox();
    skyBox->setNightState(isNight());

    float nearPlane = gPhonePerf[3];
    float farPlane = GetLowResFarPlane();
    glitch::core::vector2d<float> fogRange(nearPlane,
                                           farPlane + (farPlane - nearPlane) * (2.0f / 3.0f));
    driver->getGlobalMaterialParameters()->setParameter(driver->getFogParameterID(), 0, sky.fog);
    driver->getGlobalMaterialParameters()->setParameter(driver->getFogParameterID() + 2, 0,
                                                        fogRange);

    glitch::scene::CSceneManager* scene =
        Application::GetInstance()->getDevice()->getSceneManager();

    if (gUseDynamicLights && !gUseCustomLights && GS3DStuff::lightNode) {
        glitch::scene::ISceneNodeAnimator* animator =
            GS3DStuff::lightNode->getAnimators().first->value;
        glitch::scene::ITimelineController* timeline = animator->getTimelineController();
        animator->setCurrentAnimation(gDayStateInfos[state].name);
        int start = timeline->getStart();
        int length = timeline->getLength();
        float ratio;
        if (isNight()) {
            if (now < NightStart) {
                now += 86400000LL;
                ratio = (float)(now - NightStart) / (float)NightDuration;
            } else {
                ratio = (float)(now - NightStart) / (float)NightDuration;
            }
        } else {
            const DayStateInfo* info = gDayStateInfos + state;
            ratio = (float)(now - *info->start) / (float)*info->duration;
        }
        length = start + (int)(length * ratio);
        timeline->setSpeed(0.0f);
        timeline->setTime(length);
        animator->animate(glitch::os::Timer::getTime());

        LightSceneNode* used = (LightSceneNode*)GS3DStuff::usedLightNode;
        glitch::scene::ISceneNode* environment =
            GS3DStuff::lightNode->getSceneNodeFromUID("ambient-environment-light");
        LightSceneNode* ambientLightNode = ambientNode;
        if (!ambientLightNode)
            ambientLightNode = (LightSceneNode*)GS3DStuff::lightNode->getSceneNodeFromUID(
                gDefaultAmbientLightName);
        const char* directName = isSunLit() ? "Direct01-light" : "Direct02-light";
        LightSceneNode* direct =
            (LightSceneNode*)GS3DStuff::lightNode->getSceneNodeFromUID(directName);
        if (!direct)
            direct = (LightSceneNode*)GS3DStuff::lightNode->getSceneNodeFromUID("Direct01-light");

        boost::intrusive_ptr<glitch::video::CLight> ambientLight(ambientLightNode->light);
        boost::intrusive_ptr<glitch::video::CLight> directLight(direct->light);
        boost::intrusive_ptr<glitch::video::CLight> usedLight(used->light);
        direct->getAbsoluteTransformation();

        glitch::video::SColorf ambient = ambientLight->diffuse;
        glitch::video::SColorf diffuse = directLight->diffuse;
        if (useDirectColor) {
            finalColor = directColor;
        } else {
            directColor = diffuse;
            finalColor = diffuse;
        }
        if (doubleDirect) {
            finalColor.r *= 2.0f;
            finalColor.g *= 2.0f;
            finalColor.b *= 2.0f;
        }
        if (subtractAmbient) {
            finalColor.r -= ambient.r;
            finalColor.g -= ambient.g;
            finalColor.b -= ambient.b;
        }
        glitch::video::SColorf light = finalColor;
        const float diffuseScale = getDiffuseScale();
        usedLight->diffuse = light * diffuseScale;
        usedLight->type = 2;

        glitch::core::vector3d<float> direction = direct->getParent()->getAbsolutePosition();
        direction.normalize();
        glitch::core::CMatrix4<float> matrix;
        matrix.makeIdentity();
        matrix.M[8] = direction.X;
        matrix.M[9] = direction.Y;
        matrix.M[10] = direction.Z;
        used->setAbsoluteTransformation(matrix);

        glitch::video::SColorf color;
        if (useAmbientColor) {
            color = ambientColor;
        } else {
            float blend = isAmbientBlending() ? 1.0f - ambientBlendTime / 1000.0f : 1.0f;
            lerpColor(ambient, previousColor, ambient, blend);
            ambientColor = ambient;
            color = ambient;
        }
        usedLight->ambient = color * (g_globalMult * g_ambMult);

        ambientLightNode->setVisible(false);
        environment->setVisible(false);
        direct->setVisible(false);
    }

    UpdateSkyEntity(scene, GS3DStuff::skyBox->moon, GS3DStuff::moonNode, GS3DStuff::moonGlow);
    UpdateSkyEntity(scene, GS3DStuff::skyBox->sun, GS3DStuff::sunNode, GS3DStuff::sunGlow);
    if (GS3DStuff::sunGlow)
        GS3DStuff::sunGlow->setVisible(false);
    if (GS3DStuff::moonGlow)
        GS3DStuff::moonGlow->setVisible(false);

    if (gUseDynamicLights && skyBox) {
        skyBox->setSkyColor(sky.gradient[0], sky.gradient[1], sky.gradient[2], sky.gradient[3],
                            sky.gradient[4]);
        bool night = state == 3;
        if (night)
            skyBox->setCityColor(glitch::video::SColor(255, 255, 255, 255));
        else
            skyBox->setCityColor(sky.sun);
    }
}

void DayTime::update(double dt)
{
    if (dt > 100.0)
        dt = 100.0;
    adjustTime();
    if (!paused) {
        previousTime = time;
        long long previous = time;
        if (useFixedHour)
            time = (long long)(fixedHour * 3600000.0f);
        else
            time = previous + (long long)(dt * 120.0 * timeScale);
    }
    if (ambientBlendTime > 0)
        ambientBlendTime = (int)(ambientBlendTime - dt);
    UpdateInfo();
}
