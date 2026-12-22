// Reconstructed from Miami retail assembly.
// Releases the shared tweak object, clears the singleton and frees the zone
// buffer.

void CustomFree(void* pointer, int flags);

class EnvZoneTweak {
public:
    virtual ~EnvZoneTweak();
};

class EnvZoneMgr;

extern EnvZoneTweak* gEnvZoneTweaks;
extern EnvZoneMgr* gEnvZoneMgr;

class EnvZoneMgr {
public:
    ~EnvZoneMgr();

private:
    char unknown0[20];
    void* zones; // +20
};

EnvZoneMgr::~EnvZoneMgr()
{
    delete gEnvZoneTweaks;
    gEnvZoneTweaks = 0;
    gEnvZoneMgr = 0;
    if (zones)
        CustomFree(zones, 0);
}
