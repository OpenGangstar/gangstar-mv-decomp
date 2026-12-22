// Reconstructed from Miami retail assembly.
// GlobalTweaks' constructor (C1; retail emits it WEAK, from a header
// inline). It registers the "globals" tweak page and its debug globals with
// glitch's CTweakable, and gives the two integer tweaks range
// descriptions. setRangeDesc is called through GCC's local IPA clone
// (.clone.8), which drops its constant third argument. Four of the names
// were already in the translation unit's string pool, ahead of this
// function's strings, so they are named arrays here, each in its own
// section. The constructor is defined out of line and weak, which also
// emits a C2 that retail does not have; the unit discards it. An
// undefined key function keeps the GlobalTweaks vtable out of this object.

namespace std {
template <class C> struct char_traits;
template <class T> class allocator;
template <class C, class Traits = char_traits<C>, class Alloc = allocator<C> >
class basic_string {
public:
    basic_string& operator=(const C* text)
    {
        _M_assign(text, text + __builtin_strlen(text));
        return *this;
    }
    void _M_assign(const C* first, const C* last);
private:
    C* start;
    C* finish;
    C* endOfStorage;
    C staticBuffer[12];
};
typedef basic_string<char> string;
}

namespace glitch {
class IDevice;
namespace debugger {
class CTweakable {
public:
    CTweakable(IDevice* device);
    virtual ~CTweakable();
    virtual void onSetValue(const std::string& name);

    void registerVariable(const char* name, float& value);
    void registerVariable(const char* name, int& value);
    void registerVariable(const char* name, bool& value);

protected:
    unsigned char unknown4[0x54 - 4];
    std::string pageName;   // +0x54
};
}
}

void CTweakable_setRangeDesc(glitch::debugger::CTweakable* tweakable, const char* name, const char* range)
    __asm__("_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8");

struct SDeviceView;

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    glitch::IDevice* device;   // +0x179bc
};

extern float g_collisionFrontDistance;
extern float g_collisionUpperDistance;
extern bool gAddSleepTime;
extern bool gTrackMem;
extern bool gDebugBoundingBoxes;
extern bool gDebugCollision;
extern bool g_showPath;
extern bool g_printFps;
extern bool g_printMem;
extern bool g_printSpawnInfo;
extern bool g_useLightings;
extern float g_texLODBias;
extern int gMaxDynamicBatchSegmentSize;
extern bool g_tweakWantedLevel;
extern int g_tweakedWantedLevel;
extern bool g_tweakPlayerHealth;
extern int g_tweakedPlayerHealth;
extern int gDebugMetatype;
extern bool gDebugSpawn;
extern bool gPrintPlayingSounds;
extern bool gDebugSpriteFps;

static const char kTrackMem[] = "trackMem";
static const char kMaxDynamicBatchSegmentSize[] = "gMaxDynamicBatchSegmentSize";
static const char kMaxDynamicBatchSegmentRange[] = "[0, 4096]";
static const char kDebugSpawn[] = "gDebugSpawn";

class GlobalTweaks : public glitch::debugger::CTweakable {
public:
    GlobalTweaks();
    virtual void key();   // key function placeholder, defined elsewhere
};

__attribute__((weak)) GlobalTweaks::GlobalTweaks()
    : glitch::debugger::CTweakable(Application::GetInstance()->device)
{
    pageName = "globals";
    registerVariable("g_collisionFrontDistance", g_collisionFrontDistance);
    registerVariable("g_collisionUpperDistance", g_collisionUpperDistance);
    registerVariable("gAddSleepTime", gAddSleepTime);
    registerVariable(kTrackMem, gTrackMem);
    registerVariable("gDebugBoundingBoxes", gDebugBoundingBoxes);
    registerVariable("gDebugCollision", gDebugCollision);
    registerVariable("showPath", g_showPath);
    registerVariable("printFps", g_printFps);
    registerVariable("printMem", g_printMem);
    registerVariable("printSpawnInfo", g_printSpawnInfo);
    registerVariable("useLightings", g_useLightings);
    registerVariable("texLODBias", g_texLODBias);
    registerVariable(kMaxDynamicBatchSegmentSize, gMaxDynamicBatchSegmentSize);
    CTweakable_setRangeDesc(this, kMaxDynamicBatchSegmentSize, kMaxDynamicBatchSegmentRange);
    registerVariable("tweakWantedLevel", g_tweakWantedLevel);
    registerVariable("wantedLevel", g_tweakedWantedLevel);
    registerVariable("tweakPlayerHealth", g_tweakPlayerHealth);
    registerVariable("tweakedPlayerHealth", g_tweakedPlayerHealth);
    CTweakable_setRangeDesc(this, "tweakedPlayerHealth", "[0,100]");
    registerVariable("Metatype (press L to spawn)", gDebugMetatype);
    registerVariable(kDebugSpawn, gDebugSpawn);
    registerVariable("print playing sounds", gPrintPlayingSounds);
    registerVariable("display sprite fps", gDebugSpriteFps);
}
