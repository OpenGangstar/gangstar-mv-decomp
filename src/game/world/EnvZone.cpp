// EnvZone.cpp: one source for the retail translation unit EnvZone.cpp (STT_FILE #12378),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former per-function
// units (EnvZoneCompareDeactivate.cpp, EnvZoneConstructors.cpp, EnvZoneDestructors.cpp,
// EnvZoneMgrDestructors.cpp, EnvZoneMgrZones.cpp, EnvZoneMixContains.cpp) and the
// unintegrated EnvZoneMgrGet.cpp, EnvZoneSwitchAmbientSound.cpp and
// EnvZoneMgrConstructor.cpp. Reconstructed from Miami retail assembly; functions appear in
// retail address order. Unmatched functions of the TU (the zone-vector helpers) are
// only declared.
//
// Partial Miami ABI views. EnvZone derives from the 44-byte LevelObject: bounding box
// +44..+64, colours +68/+72/+76, day and night sounds +80/+84, ambient
// sound handles +88/+92 and the owned ambient light name +96. The destructor is EnvZone's key
// function, so this file emits its vtable. EnvZoneTweak's destructor is folded in from
// the world pool worker (EnvZoneTweakDestructors.cpp). EnvZoneMgr holds the current zone +0, the
// ambient zone +4, the transition times +8/+12, the night flag +16, the STLport zone vector
// (GameAllocator) +20 and the last player position +32.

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
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    T X, Y, Z;
};
} // namespace core
namespace core {
class quaternion;
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
// Four bytes, copied and compared as one word.
struct SColor {
    SColor() {}
    SColor(unsigned char r, unsigned char g, unsigned char b, unsigned char a) : r(r), g(g), b(b), a(a) {}
    bool operator==(const SColor& other) const { return value() == other.value(); }
    void set(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
    {
        a = alpha;
        r = red;
        g = green;
        b = blue;
    }
    // Gives all four components the same value.
    void setAll(unsigned char value)
    {
        a = value;
        b = value;
        g = value;
        r = value;
    }

    unsigned char r, g, b, a;

private:
    unsigned int& value() { return *reinterpret_cast<unsigned int*>(this); }
    const unsigned int& value() const { return *reinterpret_cast<const unsigned int*>(this); }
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
    T* begin() { return start; }
    T* end() { return finish; }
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

extern "C" double sqrt(double value);

void lerpColor(glitch::video::SColor& out, const glitch::video::SColor& from,
               const glitch::video::SColor& to, float t);

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int sound, int channel, float fadeTime);
    int playEx(int sound, const glitch::core::vector3d<float>* position, bool loop, float volume,
               int fadeTime, bool ambient, float pitch, void (*callback)());

    unsigned char unknown0[636];
    bool forceAmbient; // +636
};

class DayTime {
public:
    float getTime() const;
    void setAmbientLightName(const char* name);

    static DayTime s_dayTime;
};

class CHudManager {
public:
    void retroEffect(const glitch::video::SColor& top, const glitch::video::SColor& middle,
                     const glitch::video::SColor& bottom);

    static CHudManager* s_hudManager;
};

class FileManager {
public:
    int _GetIdFromDvdName(const char* name);

    static FileManager* s_mgr;
};

class StateMachine {
public:
    static bool s_isInMainMenu;
};

struct PhonePerf {
    bool unknown0;
    bool unknown1;
    bool ambientSounds; // +2
};

extern PhonePerf gPhonePerf;

// The character interface of the player sits at +4. Only isInVehicle's slot is observed.
class PlayerCharacter {
public:
    virtual void characterSlot0();
    virtual void characterSlot1();
    virtual void characterSlot2();
    virtual void characterSlot3();
    virtual void characterSlot4();
    virtual void characterSlot5();
    virtual void characterSlot6();
    virtual void characterSlot7();
    virtual void characterSlot8();
    virtual void characterSlot9();
    virtual void characterSlot10();
    virtual void characterSlot11();
    virtual void characterSlot12();
    virtual void characterSlot13();
    virtual void characterSlot14();
    virtual void characterSlot15();
    virtual void characterSlot16();
    virtual void characterSlot17();
    virtual void characterSlot18();
    virtual void characterSlot19();
    virtual void characterSlot20();
    virtual void characterSlot21();
    virtual void characterSlot22();
    virtual void characterSlot23();
    virtual void characterSlot24();
    virtual void characterSlot25();
    virtual void characterSlot26();
    virtual void characterSlot27();
    virtual void characterSlot28();
    virtual void characterSlot29();
    virtual void characterSlot30();
    virtual void characterSlot31();
    virtual void characterSlot32();
    virtual void characterSlot33();
    virtual void characterSlot34();
    virtual void characterSlot35();
    virtual void characterSlot36();
    virtual void characterSlot37();
    virtual void characterSlot38();
    virtual void characterSlot39();
    virtual void characterSlot40();
    virtual void characterSlot41();
    virtual void characterSlot42();
    virtual void characterSlot43();
    virtual void characterSlot44();
    virtual void characterSlot45();
    virtual void characterSlot46();
    virtual void characterSlot47();
    virtual void characterSlot48();
    virtual void characterSlot49();
    virtual void characterSlot50();
    virtual void characterSlot51();
    virtual void characterSlot52();
    virtual void characterSlot53();
    virtual void characterSlot54();
    virtual void characterSlot55();
    virtual void characterSlot56();
    virtual void characterSlot57();
    virtual void characterSlot58();
    virtual void characterSlot59();
    virtual void characterSlot60();
    virtual void characterSlot61();
    virtual void characterSlot62();
    virtual void characterSlot63();
    virtual void characterSlot64();
    virtual void characterSlot65();
    virtual void characterSlot66();
    virtual bool isInVehicle(); // +268
};

class PlayerObject {
public:
    virtual void slot0();
};

class Player : public PlayerObject, public PlayerCharacter {
public:
    bool isDriving() { return (movementFlags & 0x400) && isInVehicle(); }

    static Player* s_player;

    unsigned char unknown8[1408];
    unsigned int movementFlags; // +1416
};

namespace Structs {
// The exported record: colours are stored as a, r, g, b integers.
struct EnvZone {
    unsigned char unknown0[64];
    int lightColor[4];        // +64
    const char* ambientLight; // +80
    int fogColor[4];          // +84
    int maxX, maxY, maxZ;     // +100
    int minX, minY, minZ;     // +112
    const char* daySound;     // +124
    const char* nightSound;   // +128
    int ambientColor[4];      // +132
};
} // namespace Structs

typedef glitch::core::vector3d<float> Vec3;
class LevelObject;
typedef void (*SceneNodeCleanup)(void*, glitch::scene::ISceneNode*, int, char*);

// The 52 virtual slots follow the retail vtable.
class LevelObject {
public:
    LevelObject();
    virtual void* grabSceneNode(int, void***);                        // 0
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);                           // 5
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;                         // 10
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vec3 getTargetingOffset() const;                          // 15
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();                                       // 20
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vec3 GetPosition() const;                                 // 23 (+0x5c)
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vec3 GetRight() const;                                    // 25
    virtual Vec3 GetFront() const;
    virtual void SetPosition(const Vec3&);
    virtual void SetRotation(const Vec3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);                                // 30
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;                                 // 32 (+0x80)
    virtual int getHealth() const;                                    // 33 (+0x84)
    virtual bool isDead() const;
    virtual float getSpeed() const;                                   // 35
    virtual Vec3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual glitch::scene::ISceneNode* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);                                         // 40
    virtual void Stop();
    virtual void enable();                                            // 42 (+0xa8)
    virtual void disable();                                           // 43 (+0xac)
    virtual void init();
    virtual void clean();                                             // 45
    virtual int applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);                 // 50
    virtual void playSFX(int);

private:
    char unknown4[40];
};

class EnvZone : public LevelObject {
public:
    EnvZone();
    EnvZone(const EnvZone& other);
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
    friend class EnvZoneMgr;

    glitch::core::vector3d<float> minEdge; // +44
    glitch::core::vector3d<float> maxEdge; // +56
    enum { Ambient, Fog, Light };
    glitch::video::SColor colors[3];       // +68
    int daySound;                          // +80
    int nightSound;                        // +84
    int ambientSound;                      // +88
    int ambientChannel;                    // +92
    const char* ambientLight;              // +96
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
    void Update(int elapsed, const glitch::core::vector3d<float>& position);

private:
    EnvZone* currentZone;                                   // +0
    EnvZone* ambientZone;                                   // +4
    int transitionElapsed;                                  // +8
    int transitionTime;                                     // +12
    bool night;                                             // +16
    std::vector<EnvZone*, GameAllocator<EnvZone*> > zones;  // +20
    glitch::core::vector3d<float> lastPosition;             // +32
};

float gTopBottomRatio = 40.0f;
int gEnvZoneTransitionTime = 4000;  // milliseconds
float gEnvZoneNightStart = 18.0f;   // hours
float gEnvZoneDayStart = 5.0f;      // hours
bool gEnvZoneOverride;
EnvZoneTweak* gEnvZoneTweaks;
EnvZoneMgr* gEnvZoneMgr;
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
    return daySound == other.daySound
        && colors[Ambient] == other.colors[Ambient]
        && colors[Fog] == other.colors[Fog]
        && colors[Light] == other.colors[Light];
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

// Starts the zone's night or day ambience unless one is playing, the phone has none, the main
// menu is up or, on request, the player is driving.
void EnvZone::Activate(int fadeTime, bool checkPlayer)
{
    SoundManager* soundManager = SoundManager::getInstance();
    const float time = DayTime::s_dayTime.getTime();
    int sound;
    if (time >= gEnvZoneNightStart || time < gEnvZoneDayStart)
        sound = nightSound;
    else
        sound = daySound;
    if (sound < 0 || ambientChannel >= 0)
        return;
    ambientSound = sound;
    if (!gPhonePerf.ambientSounds || StateMachine::s_isInMainMenu)
        return;
    if (!checkPlayer || !Player::s_player->isDriving()) {
        const int current = ambientSound;
        soundManager->forceAmbient = true;
        const int channel = soundManager->playEx(current, 0, true, 1.0f, fadeTime, true, 1.0f, 0);
        soundManager->forceAmbient = false;
        ambientChannel = channel;
    }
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
    if (nightSound != daySound) {
        Deactivate(gEnvZoneTransitionTime);
        Activate(gEnvZoneTransitionTime, true);
    }
}

void EnvZone::Mix(EnvZone* other, float t, glitch::video::SColor& ambient,
                  glitch::video::SColor& fog, glitch::video::SColor& light)
{
    if (!other)
        other = this;
    lerpColor(ambient, other->colors[Ambient], colors[Ambient], t);
    lerpColor(fog, other->colors[Fog], colors[Fog], t);
    lerpColor(light, other->colors[Light], colors[Light], t);
}

// Finds the zone that contains the player. Entering another one fades its sound and colours in,
// at once after a jump of more than 500 units.
void EnvZoneMgr::Update(int elapsed, const glitch::core::vector3d<float>& position)
{
    const float dx = position.X - lastPosition.X;
    const float dy = position.Y - lastPosition.Y;
    const float dz = position.Z - lastPosition.Z;
    const double distance = sqrt(dx * dx + dy * dy + dz * dz);
    lastPosition = position;

    EnvZone* zone = 0;
    if (!ambientZone || !ambientZone->Contains(position)) {
        for (EnvZone** it = zones.start; it != zones.end(); ++it) {
            EnvZone* candidate = *it;
            if (candidate->Contains(position)) {
                zone = candidate;
                break;
            }
        }
    }

    const float time = DayTime::s_dayTime.getTime();
    bool isNight = time >= gEnvZoneNightStart || time < gEnvZoneDayStart;

    if (zone && ambientZone != zone) {
        EnvZone* old = ambientZone;
        transitionElapsed = 0;
        transitionTime = gEnvZoneTransitionTime;
        if ((float)distance > 500.0f)
            transitionTime = 1;
        currentZone = old;
        ambientZone = zone;
        if (old) {
            if ((!isNight && old->daySound == zone->daySound)
                || (isNight && old->nightSound == zone->nightSound)) {
                zone->ambientChannel = old->ambientChannel;
                ambientZone->ambientSound = currentZone->ambientSound;
                currentZone->ambientSound = currentZone->ambientChannel = -1;
            } else {
                old->Deactivate(transitionTime);
            }
        }
        if (ambientZone) {
            ambientZone->Activate(transitionTime, true);
            DayTime::s_dayTime.setAmbientLightName(ambientZone->ambientLight);
        }
    }

    if (night != isNight) {
        night = isNight;
        ambientZone->SwitchAmbientSound(isNight);
    }

    const float ratio = (float)transitionElapsed / (float)transitionTime;
    int newElapsed = elapsed + transitionElapsed;
    if (newElapsed > transitionTime)
        newElapsed = transitionTime;
    transitionElapsed = newElapsed;

    glitch::video::SColor top;
    glitch::video::SColor middle;
    glitch::video::SColor bottom;
    if (ambientZone)
        ambientZone->Mix(currentZone, ratio, top, middle, bottom);
    if (gEnvZoneOverride) {
        top = gTopColor;
        middle = gMiddleColor;
        bottom = gBottomColor;
    }
    middle = gMiddleColor;
    CHudManager::s_hudManager->retroEffect(top, middle, bottom);
}

// Reads the exported bounds, colours (opaque black becomes white), sounds and light name. The
// night sound falls back to the day sound.
void EnvZone::Load(const Structs::EnvZone& data)
{
    const glitch::core::vector3d<float> newMin(data.minX, data.minY, data.minZ);
    const glitch::core::vector3d<float> newMax(data.maxX, data.maxY, data.maxZ);
    minEdge = newMin;
    maxEdge = newMax;
    colors[Ambient].set(data.ambientColor[3], data.ambientColor[2], data.ambientColor[1], data.ambientColor[0]);
    colors[Fog].set(data.fogColor[3], data.fogColor[2], data.fogColor[1], data.fogColor[0]);
    colors[Light].set(data.lightColor[3], data.lightColor[2], data.lightColor[1], data.lightColor[0]);
    const glitch::video::SColor black(0, 0, 0, 255);
    for (int i = 0; i < 3; ++i) {
        if (colors[i] == black)
            colors[i].setAll(255);
    }
    daySound = FileManager::s_mgr->_GetIdFromDvdName(data.daySound);
    nightSound = FileManager::s_mgr->_GetIdFromDvdName(data.nightSound);
    if (nightSound < 0)
        nightSound = daySound;
    if (data.ambientLight)
        ambientLight = data.ambientLight;
}

// The copy constructor default-constructs the LevelObject base and copies the zone
// bounds and colours.
EnvZone::EnvZone(const EnvZone& other)
    : LevelObject(), minEdge(other.minEdge), maxEdge(other.maxEdge)
{
    colors[Ambient] = other.colors[Ambient];
    colors[Fog] = other.colors[Fog];
    colors[Light] = other.colors[Light];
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
    if (ambientLight)
        delete ambientLight;
    ambientLight = 0;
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
    daySound = -1;
    nightSound = -1;
    ambientSound = -1;
    ambientChannel = -1;
    ambientLight = 0;
}

// The path of SoundManager.h, as its inline functions pass it to the allocator. Retail keeps the
// string in this file's pool, but no surviving code refers to it.
static const char kSoundManagerHeader[] __attribute__((used)) =
    "..\\..\\..\\project_vs2008/..\\sources/io/audio/soundManager.h";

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
    lastPosition.X = 0.0f;
    lastPosition.Y = 0.0f;
    lastPosition.Z = 0.0f;
    zones.start = 0;
    zones.finish = 0;
    zones.endOfStorage = 0;
    gEnvZoneMgr = this;
    Reset();
    gEnvZoneTweaks = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\EnvZone.cpp", 223)
        EnvZoneTweak();
    night = false;
}

// Sky gradient colours, set by the static initializer.
glitch::video::SColor gTopColor(255, 255, 255, 255);
glitch::video::SColor gMiddleColor(255, 255, 255, 255);
glitch::video::SColor gBottomColor(255, 255, 255, 255);
