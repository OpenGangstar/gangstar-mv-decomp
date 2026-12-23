// DayTime.cpp: one source for the retail translation unit DayTime.cpp (STT_FILE #12298, retail
// path Game/Gangstar/DayTime.cpp), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It
// merges the former per-function units DayTimeLerpByteColor.cpp ... DayTimeSetAmbientLightName.cpp
// and the pool units DayTimeInit.cpp, DayTimeDestructor.cpp and DayTimeDeinit.cpp on one class
// view. Functions appear in retail address order. The constructors, UpdateNeonObjects,
// ParseSceneNodeList, adjustTime, UpdateSkyEntity, UpdateInfo and the static initializer are
// not matched yet.
//
// Reconstructed from Miami retail assembly. FromHexa follows gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984; the WCH MIT notice is retained at
// src/game/world/WCH-LICENSE.txt. Offsets are those of the retail loads and stores; no complete
// object size is claimed.

extern "C" int sprintf(char* buffer, const char* format, ...);

namespace glitch {
namespace memory {
extern void* Matrix4Pool;
}
namespace video {
// glitch::video::SColor interpolates byte 3 (alpha) first, then bytes 0..2.
struct SColor {
    unsigned char c0;
    unsigned char c1;
    unsigned char c2;
    unsigned char alpha;
};

struct SColorf {
    float r;
    float g;
    float b;
    float a;
};

class CLight {
public:
    ~CLight()
    {
        if (__builtin_expect(!ownsMatrix, 1)) {
            void* block = matrix;
            *(void**)block = memory::Matrix4Pool;
            memory::Matrix4Pool = block;
        }
        matrix = 0;
    }
    int referenceCount;
    char unknown4[16];
    SColorf diffuse;   // +20
    char unknown36[44];
    void* matrix;      // +80
    bool ownsMatrix;   // +84
};

inline void intrusive_ptr_add_ref(CLight* light) { ++light->referenceCount; }
inline void intrusive_ptr_release(CLight* light)
{
    if (__builtin_expect(--light->referenceCount == 0, 1))
        delete light;
}
}  // namespace video

namespace scene {
class ISceneNode {
public:
    ISceneNode* getSceneNodeFromUID(const char* uid);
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

class LightSceneNode : public glitch::scene::ISceneNode {
public:
    char unknown0[304];
    glitch::video::CLight* light;  // +304
};

class CustomSkyBoxSceneNode {
public:
    void setNightState(bool night);
};

class GS3DStuff {
public:
    static CustomSkyBoxSceneNode* getSkyBox();
    static glitch::scene::ISceneNode* lightNode;
};

class IVideoDriver;
IVideoDriver* GetVideoDriver();

class Tweak {
public:
    virtual ~Tweak();
};

// gDayStateInfos holds 12-byte records; +8 points at the duration.
struct DayStateInfo {
    const char* name;
    int unknown4;
    int* duration;  // +8
};

extern DayStateInfo gDayStateInfos[];
extern const char* gDefaultAmbientLightName;
extern signed char* gPattern;
extern int gPatternLength;
extern Tweak* g_tweaks[4];
extern Tweak* g_dayTweak2;
extern Tweak* g_dayTweak;
extern Tweak* gNeonTweaks;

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
        glitch::video::SColor gradient[5];  // +0
        glitch::video::SColor sun;          // +20
        glitch::video::SColor fog;          // +24
        float value28;                      // +28
        float value32;                      // +32
        float value36;                      // +36
    };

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
    void UpdateInfo();

    static DayTime s_dayTime;

private:
    int state;                              // +4
    long long time;                         // +8: clock in milliseconds
    long long previousTime;                 // +16
    float timeScale;                        // +24
    bool paused;                            // +28
    unsigned char unknown29[7];
    int currentHour;                        // +36
    bool useFixedHour;                      // +40
    float fixedHour;                        // +44
    unsigned char unknown48[224];
    LightSceneNode* ambientNode;            // +272
    int ambientBlendTime;                   // +276: countdown in milliseconds
    glitch::video::SColorf previousColor;   // +280
};

// Unpacks a 0xAARRGGBB value into byte order R, G, B, A. The byte-aligned four-byte colour is
// returned in r0, so GCC builds it in a stack slot and reassembles it byte by byte.
struct HexaColor {
    HexaColor(unsigned char r, unsigned char g, unsigned char b, unsigned char a)
        : c0(r), c1(g), c2(b), c3(a) {}
    unsigned char c0, c1, c2, c3;
};

static const char ambientLightUidFormat[] = "%s-light";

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

HexaColor FromHexa(unsigned int value)
{
    return HexaColor(value >> 16, value >> 8, value, value >> 24);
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

// Selects the ambient light scene node "<name>-light" (falling back to the default ambient
// light), captures the previous light's colour as the blend start and restarts the 1000 ms
// ambient blend.
void DayTime::setAmbientLightName(const char* name)
{
    char uid[64];
    sprintf(uid, ambientLightUidFormat, name);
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
