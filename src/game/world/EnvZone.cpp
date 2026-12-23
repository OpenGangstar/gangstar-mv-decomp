// EnvZone.cpp: one source for the retail translation unit EnvZone.cpp (STT_FILE #12378),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former per-function
// units (EnvZoneCompareDeactivate.cpp, EnvZoneConstructors.cpp, EnvZoneDestructors.cpp,
// EnvZoneMgrDestructors.cpp, EnvZoneMgrZones.cpp, EnvZoneMixContains.cpp) and the
// unintegrated EnvZoneMgrGet.cpp, EnvZoneSwitchAmbientSound.cpp and
// EnvZoneMgrConstructor.cpp. Reconstructed from Miami retail assembly; functions appear in
// retail address order. Unmatched functions of the TU (Activate, Load, EnvZoneMgr::Update
// and the zone-vector helpers) are only declared.
//
// Partial Miami ABI views. EnvZone derives from the 44-byte LevelObject: bounding box
// +44..+64, colours +68/+72/+76, current and requested ambient tracks +80/+84, ambient
// sound handles +88/+92 and the owned sound +96. EnvZone::slot0 is an undefined key
// function so EnvZone's vtable stays external. EnvZoneTweak's destructor is folded in from
// the world pool worker (EnvZoneTweakDestructors.cpp). EnvZoneMgr holds the current zone +0, the
// ambient zone +4, a flag +16, the STLport zone vector (GameAllocator) +20 and three
// floats +32.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
void CustomFree(void* pointer, int flags);

inline void* operator new(unsigned int size, const char* file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

// STLport strings and maps, as far as glitch's CTweakable uses them.
namespace stlp_priv {
template<class C, class A> class _String_base {
public:
    ~_String_base() { _M_deallocate_block(); }

protected:
    void _M_deallocate_block();

    C staticBuffer[16];
    C* finish;
    C* startOfStorage;
};
} // namespace stlp_priv

namespace std {
template<class C> struct char_traits;
template<class T> class allocator;
template<class T> struct less;
template<class First, class Second> struct pair;

template<class C, class Tr, class A> class basic_string : protected stlp_priv::_String_base<C, A> {
public:
    basic_string& operator=(const C* text) { return _M_assign(text, text + __builtin_strlen(text)); }
    basic_string& _M_assign(const C* first, const C* last);
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

template<class K, class V, class Compare, class A> class map {
public:
    template<class KT> V& operator[](const KT& key);

private:
    unsigned char tree[24];
};
} // namespace std

namespace glitch {
class IDevice;
namespace io {
class IWriteFile;
enum E_ATTRIBUTE_TYPE { EAT_INT = 0, EAT_BOOL = 3 };
} // namespace io
namespace core {
template<class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
} // namespace core
namespace video {
struct SColor {
    SColor() {}
    SColor(unsigned char r, unsigned char g, unsigned char b, unsigned char a) : r(r), g(g), b(b), a(a) {}

    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int color;
    };
};
} // namespace video
namespace debugger {
class CTweakable {
public:
    struct SMapping {
        SMapping(io::E_ATTRIBUTE_TYPE type, void* value);
        SMapping& operator=(const SMapping& other);

        io::E_ATTRIBUTE_TYPE type;
        void* value;
        std::string range;
        std::string desc;
    };

    CTweakable(IDevice* device);
    virtual ~CTweakable();
    // Return types are not observed; no code here calls these.
    virtual const char* getInstanceName() const;
    virtual const char* getXML() const;
    virtual void writeValues(io::IWriteFile* file);
    virtual void onSetValue(const std::string& name);

    // The overloads used once are inlined here, as in retail; the others are called.
    void registerVariable(const char* name, int& value)
    {
        registerVariableName(name);
        mappings[name] = SMapping(io::EAT_INT, &value);
    }
    void registerVariable(const char* name, bool& value)
    {
        registerVariableName(name);
        mappings[name] = SMapping(io::EAT_BOOL, &value);
    }
    void registerVariable(const char* name, float& value);
    void registerVariable(const char* name, video::SColor& value);

protected:
    void registerVariableName(const char* name);

    std::map<std::string, SMapping, std::less<std::string>,
             std::allocator<std::pair<const std::string, SMapping> > > mappings; // +4
    unsigned char unknown1c[0x54 - 0x1c];
    std::string pageName;                                                        // +0x54
};
} // namespace debugger
} // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

namespace std {
struct __true_type {};

template<class T, class A> class vector {
public:
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int n) { return start[n]; }

    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            _M_insert_overflow(finish, value, __true_type(), 1, true);
        }
    }

    void clear()
    {
        if (start != finish)
            finish = start;
    }

    void resize(unsigned int count, const T& value = T());
    void _M_insert_overflow(T* position, const T& value, const __true_type&,
                            unsigned int count, bool atEnd);

    T* start;
    T* finish;
    T* endOfStorage;
};
} // namespace std

template<class T> class GameAllocator {};

void lerpColor(glitch::video::SColor& out, const glitch::video::SColor& from,
               const glitch::video::SColor& to, float t);

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int sound, int channel, float fadeTime);
};

namespace Structs {
struct EnvZone;
} // namespace Structs

struct EnvZoneSound {
    int unknown0;
};

class LevelObject {
public:
    LevelObject();
    virtual ~LevelObject();

private:
    char unknown4[40];
};

class EnvZone : public LevelObject {
public:
    EnvZone();
    EnvZone(const EnvZone& other);
    virtual void slot0();
    virtual ~EnvZone();

    bool Contains(const glitch::core::vector3d<float>& point);
    bool operator==(const EnvZone& other) const;
    void Deactivate(int fadeTime);
    void Activate(int fadeTime, bool restart);
    void SwitchAmbientSound(bool enable);
    void Mix(EnvZone* other, float t, glitch::video::SColor& ambient,
             glitch::video::SColor& fog, glitch::video::SColor& light);
    void Load(const Structs::EnvZone& data);

private:
    glitch::core::vector3d<float> minEdge; // +44
    glitch::core::vector3d<float> maxEdge; // +56
    glitch::video::SColor ambientColor;    // +68
    glitch::video::SColor fogColor;        // +72
    glitch::video::SColor lightColor;      // +76
    int currentAmbient;                    // +80
    int requestedAmbient;                  // +84
    int ambientSound;                      // +88
    int ambientChannel;                    // +92
    EnvZoneSound* sound;                   // +96
};

// The zone tweak panel; its inline constructor and destructor live in this TU in retail.
class EnvZoneTweak : public glitch::debugger::CTweakable {
public:
    EnvZoneTweak();
    virtual ~EnvZoneTweak() {}

    unsigned char unknown6c[124 - 0x6c];
};

typedef char EnvZoneTweakSize[sizeof(EnvZoneTweak) == 124 ? 1 : -1];

class EnvZoneMgr {
public:
    EnvZoneMgr();
    ~EnvZoneMgr();
    static EnvZoneMgr* Get();
    void Reset();
    void Add(EnvZone* zone);
    void Remove(EnvZone* zone);
    void StartAmbientSound();
    void StopAmbientSounds();

private:
    EnvZone* currentZone;                                   // +0
    EnvZone* ambientZone;                                   // +4
    unsigned char unknown8[8];
    bool unknown16;                                         // +16
    std::vector<EnvZone*, GameAllocator<EnvZone*> > zones;  // +20
    float unknown32[3];                                     // +32
};

extern EnvZoneMgr* gEnvZoneMgr;
extern EnvZoneTweak* gEnvZoneTweaks;
extern int gEnvZoneTransitionTime;
extern float gEnvZoneNightStart;
extern float gEnvZoneDayStart;
extern bool gEnvZoneOverride;
extern float gTopBottomRatio;
extern glitch::video::SColor gTopColor;
extern glitch::video::SColor gMiddleColor;
extern glitch::video::SColor gBottomColor;

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    glitch::IDevice* device; // +0x179bc
};

bool EnvZone::Contains(const glitch::core::vector3d<float>& point)
{
    return (minEdge.X <= point.X && point.X <= maxEdge.X)
         & (minEdge.Y <= point.Y && point.Y <= maxEdge.Y)
         & (minEdge.Z <= point.Z && point.Z <= maxEdge.Z);
}

bool EnvZone::operator==(const EnvZone& other) const
{
    return currentAmbient == other.currentAmbient
        && ambientColor.color == other.ambientColor.color
        && fogColor.color == other.fogColor.color
        && lightColor.color == other.lightColor.color;
}

EnvZoneMgr* EnvZoneMgr::Get()
{
    return gEnvZoneMgr;
}

// Releases the shared tweak object, clears the singleton and frees the zone buffer.
EnvZoneMgr::~EnvZoneMgr()
{
    delete gEnvZoneTweaks;
    gEnvZoneTweaks = 0;
    gEnvZoneMgr = 0;
}

void EnvZone::Deactivate(int fadeTime)
{
    if (ambientSound >= 0 && ambientChannel >= 0) {
        SoundManager::getInstance()->stop(ambientSound, ambientChannel, (float)fadeTime);
        ambientChannel = -1;
        ambientSound = -1;
    }
}

void EnvZoneMgr::StopAmbientSounds()
{
    if (currentZone)
        currentZone->Deactivate(0);
    if (ambientZone)
        ambientZone->Deactivate(0);
}

void EnvZoneMgr::StartAmbientSound()
{
    if (ambientZone)
        ambientZone->Activate(4000, false);
}

// Restarts the zone's ambient sound when the requested and current ambient tracks
// differ. The flag argument is unused in retail.
void EnvZone::SwitchAmbientSound(bool)
{
    if (requestedAmbient != currentAmbient) {
        Deactivate(gEnvZoneTransitionTime);
        Activate(gEnvZoneTransitionTime, true);
    }
}

void EnvZone::Mix(EnvZone* other, float t, glitch::video::SColor& ambient,
                  glitch::video::SColor& fog, glitch::video::SColor& light)
{
    if (!other)
        other = this;
    lerpColor(ambient, other->ambientColor, ambientColor, t);
    lerpColor(fog, other->fogColor, fogColor, t);
    lerpColor(light, other->lightColor, lightColor, t);
}

// The copy constructor default-constructs the LevelObject base and copies the zone
// bounds and colours.
EnvZone::EnvZone(const EnvZone& other)
    : LevelObject(), minEdge(other.minEdge), maxEdge(other.maxEdge),
      ambientColor(other.ambientColor), fogColor(other.fogColor), lightColor(other.lightColor)
{
}

void EnvZoneMgr::Reset()
{
    ambientZone = 0;
    currentZone = 0;
    zones.clear();
}

void EnvZoneMgr::Remove(EnvZone* zone)
{
    unsigned int count = zones.size();
    for (unsigned int i = 0; i < count; ++i) {
        if (zones[i] == zone) {
            zones[i] = zones[count - 1];
            zones.resize(count - 1);
            return;
        }
    }
}

EnvZone::~EnvZone()
{
    if (sound)
        delete sound;
    sound = 0;
    EnvZoneMgr::Get()->Remove(this);
}

void EnvZoneMgr::Add(EnvZone* zone)
{
    zones.push_back(zone);
}

EnvZone::EnvZone()
    : minEdge(-1.0f, -1.0f, -1.0f), maxEdge(1.0f, 1.0f, 1.0f)
{
    EnvZoneMgr::Get()->Add(this);
    currentAmbient = -1;
    requestedAmbient = -1;
    ambientSound = -1;
    ambientChannel = -1;
    sound = 0;
}

// Retail keeps this string in another translation unit's pool.
static const char kTop[] = "top";

// The "envZone" tweak page: the transition and night times and the override colours. The
// constructor is WEAK in retail, without a C2; the manager's constructor calls it.
inline __attribute__((noinline)) EnvZoneTweak::EnvZoneTweak()
    : CTweakable(Application::GetInstance()->device)
{
    pageName = "envZone";
    registerVariable("transitionTimeInMs", gEnvZoneTransitionTime);
    registerVariable("nightStart", gEnvZoneNightStart);
    registerVariable("dayStart", gEnvZoneDayStart);
    registerVariable("overrideColors", gEnvZoneOverride);
    registerVariable("topBottomRatio", gTopBottomRatio);
    registerVariable(kTop, gTopColor);
    registerVariable("middle", gMiddleColor);
    registerVariable("bottom", gBottomColor);
}

// The environment-zone manager registers itself globally, resets and creates the zone
// tweak panel.
EnvZoneMgr::EnvZoneMgr()
{
    unknown32[0] = 0.0f;
    unknown32[1] = 0.0f;
    unknown32[2] = 0.0f;
    zones.start = 0;
    zones.finish = 0;
    zones.endOfStorage = 0;
    gEnvZoneMgr = this;
    Reset();
    gEnvZoneTweaks = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\EnvZone.cpp", 223)
        EnvZoneTweak();
    unknown16 = false;
}

// Sky gradient colours, set by the static initializer.
glitch::video::SColor gTopColor(255, 255, 255, 255);
glitch::video::SColor gMiddleColor(255, 255, 255, 255);
glitch::video::SColor gBottomColor(255, 255, 255, 255);
