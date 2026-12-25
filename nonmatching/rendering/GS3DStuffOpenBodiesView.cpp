// Class-view additions for the open bodies in GS3DStuffProximityDespawn.cpp,
// (drawShape and CreateMaterialRenderer are matched now), relative to
// src/game/rendering/GS3DStuff.cpp at commit 05cce812. Each group lists the lines
// added near the line named above it, so this is a reference, not a compilable unit.

// near line 52: int nativeGetDeviceType();
void GlitchFree(void* pointer);

// near line 83: public:
    template <class U> intrusive_ptr(const intrusive_ptr<U>& other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }

// near line 158: public:
    T getLength() const;
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }

// near line 290: public:
    unsigned char unknownFC[0x11c - 0xfc];
    unsigned int flags11c;

// near line 313: public:
    unsigned char storage[192];

// near line 406: public:
enum E_SHADER_STAGE { ESS_VERTEX, ESS_FRAGMENT };
class IShader : public IReferenceCounted {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, E_SHADER_STAGE stage,
                                  unsigned short index) const;
};

// near line 427: struct SIsValidSetMaterialParamaterOverload {
namespace renderpass {
// Two packed state words; bit meanings are provisional.
struct SRenderState {
    SRenderState();
    unsigned int state0;
    unsigned int state4;
    unsigned int unknown8[6];
};
}
namespace material {
struct SRenderState {
    SRenderState() {}
    unsigned int unknown0;
};
}


// near line 464: template <> intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>::~intrusiv
struct SSharedStringHeapEntry {
    struct SData {
        static SData* get(const char* text, bool create);
        static void release(SData* data);
        int ReferenceCounter;   // +0
    };
};
inline void intrusive_ptr_add_ref(SSharedStringHeapEntry::SData* data) { ++data->ReferenceCounter; }
inline void intrusive_ptr_release(SSharedStringHeapEntry::SData* data)
{
    if (--data->ReferenceCounter == 0)
        SSharedStringHeapEntry::SData::release(data);
}
    TId getId(const char* name) const;
class SSharedString {
public:
    explicit SSharedString(const char* text)
        : data(detail::SSharedStringHeapEntry::SData::get(text, true)) {}
    boost::intrusive_ptr<detail::SSharedStringHeapEntry::SData> data;
};

// STLport 5.2 short-string layout: the inline buffer is in use while the end
// of storage is the end of the buffer.
struct RandomString {
    ~RandomString()
    {
        if (!usesStaticBuffer() && buffers.pointer)
            GlitchFree(buffers.pointer);
    }
    bool usesStaticBuffer() const { return endOfStorage == buffers.characters + 16; }
    const char* c_str() const { return usesStaticBuffer() ? buffers.characters : buffers.pointer; }
    union {
        char* pointer;
        char characters[16];
    } buffers;
    char* finish;        // +16
    char* endOfStorage;  // +20
};
RandomString randomString(int length);
enum E_SHADER_PARAMETER_VALUE_TYPE { ESPVT_TEXTURE = 12 };
struct SShaderParameterDef {
    unsigned char unknown0[4];
    unsigned short type;   // +4
};

// near line 494: public:
    struct STemporaryID {
        STemporaryID() : id(0) {}
        int id;
    };
    unsigned short getId(const char* name) const
    {
        return reinterpret_cast<const Collection*>(this)->getId(name);
    }
    bool beginMaterialRenderer(const char* name, bool flag);
    unsigned short endMaterialRenderer();
    bool beginTechnique(const char* name, bool flag);
    STemporaryID endTechnique(bool flag, unsigned short id);
    bool addRenderPass(const boost::intrusive_ptr<const IShader>& shader,
                       const detail::renderpass::SRenderState& state,
                       const detail::material::SRenderState& materialState);
    STemporaryID addParameterInternal(const core::SSharedString& name, E_SHADER_PARAMETER_TYPE type,
                                      E_SHADER_PARAMETER_VALUE_TYPE valueType, unsigned int count,
                                      bool flag);
    STemporaryID addParameter(const char* name, E_SHADER_PARAMETER_TYPE type,
                              E_SHADER_PARAMETER_VALUE_TYPE valueType, unsigned int count, bool flag)
    {
        if (!current)
            return STemporaryID();
        return addParameterInternal(core::SSharedString(name), type, valueType, count, flag);
    }
    const SShaderParameterDef* getParameterDef(STemporaryID id) const;
    bool bindParameter(STemporaryID parameter, E_SHADER_PARAMETER_TYPE type, STemporaryID technique,
                       unsigned char pass, unsigned short shaderParameter, E_SHADER_STAGE stage);
    bool bindParameter(STemporaryID parameter, STemporaryID technique, unsigned char pass,
                       unsigned short shaderParameter, E_SHADER_STAGE stage)
    {
        const SShaderParameterDef* def = getParameterDef(parameter);
        if (!def)
            return false;
        return bindParameter(parameter, static_cast<E_SHADER_PARAMETER_TYPE>(def->type), technique,
                             pass, shaderParameter, stage);
    }

    unsigned char unknown20[0x70];
    void* current;                          // +0x90

// near line 505: public:
    SFixedGLShaderVertexState() {}
    void setTexCoordCount(unsigned int count) { flags = (flags & ~0xff0u) | (count << 4); }
    void setColorArray(bool enabled) { flags = (flags & ~1u) | (enabled ? 1 : 0); }

// near line 696: static const char lowerJumpNodeName[] __attribute__((section(".rodata._ZL17lower
static const char textureParameterName[] __attribute__((section(".rodata._ZL20textureParameterName"))) = "texture";
class b2Body;
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual glitch::core::vector3d<float> getPosition() const;   // slot 23 (+0x5c)
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual b2Body* getBody() const;                             // slot 31 (+0x7c)
    virtual void slot32(); virtual void slot33();
    virtual bool isDead() const;                                 // slot 34 (+0x88)
    virtual float getSpeed() const;                              // slot 35 (+0x8c)
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40(); virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44(); virtual void slot45(); virtual void slot46(); virtual void slot47();
    virtual void slot48(); virtual void slot49();
    virtual void debug(glitch::video::IVideoDriver* driver);     // slot 50
    virtual void slot51();
    bool isEnabled() const;
    int getFlags(int mask) const { return m_flags & mask; }
    bool hasFlag(unsigned int mask) const { return (m_flags & mask) == mask; }
    unsigned short m_flags;         // +4
    unsigned char unknown6[6];
    glitch::scene::ISceneNode* m_sceneNode;  // +16
    unsigned char unknown20[8];
    int m_mayhemDisabled;           // +28
    unsigned char unknown32[4];
    unsigned char unknown37[7];     // to +44
    LevelObject* despawn(LevelObject* object);
    static bool isVehicle(const LevelObject* object);
    static bool isCop(LevelObject* object);

// near line 780: class CHudManager {
    void nearCover();
    void notNearCover();
    void nearCar();
    void notNearCar();
    bool isNearShop() const;

// near line 938: public:
    bool isInCinematic() const;

// near line 961: public:
class Character;
// Partial Vehicle view over LevelObject's 52 slots.
class Vehicle : public LevelObject {
public:
    virtual void v52(); virtual void v53(); virtual void v54(); virtual void v55();
    virtual void v56(); virtual void v57(); virtual void v58(); virtual void v59();
    virtual void v60(); virtual void v61(); virtual void v62(); virtual void v63();
    virtual void v64(); virtual void v65(); virtual void v66(); virtual void v67();
    virtual void v68(); virtual void v69(); virtual void v70(); virtual void v71();
    virtual void v72(); virtual void v73(); virtual void v74();
    virtual bool isDoorClear(bool leftDoor, b2Body* body);       // slot 75 (+0x12c)
    bool canBeEntered(Character* character);

    unsigned char unobserved44[0x114 - 0x2c];
    LevelObject* m_attached;        // +0x114
    unsigned char unobserved118[0x140 - 0x118];
    bool m_flag140;                 // +0x140
    unsigned char unobserved141[0x1c9 - 0x141];
    bool m_explosionFlag;           // +0x1c9
    unsigned char unobserved1ca[0x280 - 0x1ca];
    Character* m_driver;            // +0x280
    unsigned char unobserved284[0x3a8 - 0x284];
    int m_enterDistance;            // +0x3a8
};
// Partial Character view: the getVehicle slot (+0x10c), the movement flags
// word (+0x584) consumed by isInAVehicle, and a few state flags.
class Character : public LevelObject {
    // Retail calls this out of line.
    inline bool isInAVehicle() const __attribute__((used, noinline));

    bool isFree() const { return !m_flag455 && !m_flag456; }
    bool hasMovementFlag(unsigned int mask) const { return (movementFlags & mask) == mask; }

    unsigned char unobserved44[0x455 - 0x2c];
    bool m_flag455;                  // +0x455
    bool m_flag456;
    unsigned char unobserved457[0x4a1 - 0x457];
    bool m_flag4a1;                  // +0x4a1
    unsigned char unobserved4a2[0x584 - 0x4a2];

// near line 1013: public:
    virtual Vehicle* getVehicle() const;   // slot 17
    virtual void p18(); virtual void p19(); virtual void p20(); virtual void p21();
    virtual void p22(); virtual void p23(); virtual void p24(); virtual void p25();
    virtual void p26(); virtual void p27(); virtual void p28(); virtual void p29();
    virtual void p30(); virtual void p31(); virtual void p32(); virtual void p33();
    virtual void p34();
    virtual bool inCoverRange() const;     // slot 35 (+0x8c)
class Player : public PlayerPrimary, public Character {
    virtual Vehicle* getVehicle() const;
    Vehicle* getWantedVehicle() const { return m_stealVehicle ? m_stealVehicle : m_moveTarget; }

    unsigned char unobserved58c[0x669 - 0x58c];
    bool m_inCover;                  // +0x669
    unsigned char unobserved66a[0x704 - 0x66a];
    Vehicle* m_stealVehicle;         // +0x704
    Vehicle* m_lastUsedVehicle;      // +0x708
    void* m_closestShop;             // +0x70c
    Vehicle* m_moveTarget;           // +0x710
};
class SpawnPoint {
public:
    static void ClearAllSpawnInstances();
    static glitch::core::vector3d<float> s_outterCenterCiv;
    static glitch::core::vector3d<float> s_outterCenterCar;

// near line 1037: public:
class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    static void CleanInstance();
    unsigned char unknown0[4];
    int m_level;   // +4
};

// near line 1053: struct b2Vec2 {
    void operator+=(const b2Vec2& other)
    {
        x += other.x;
        y += other.y;
    }

// near line 1098: public:
enum b2ShapeType { e_unknownShape = -1, e_circleShape, e_polygonShape };

struct b2FilterData {
    unsigned short categoryBits;   // +26
    unsigned short maskBits;       // +28
    short groupIndex;              // +30
};

    void* vtable;
    b2ShapeType m_type;     // +4
    b2Body* m_body;         // +12
    unsigned char unknown16[18];
    b2FilterData m_filter;  // +34
    unsigned char unknown40[8];
struct b2CircleShape : public b2Shape {
    b2Vec2 m_localPosition; // +48
    float m_radius;         // +56
};

class b2Body {
public:
    unsigned short m_flags;
    unsigned short unknown2;
    b2XForm m_xf;           // +4
    char pad28[72];

// near line 1475: extern glitch::scene::ISceneNode* gWaterScene;
enum E_CUSTOM_MATERIAL_TYPE {};


// near line 1549: public:
    static void drawCircle(const glitch::core::vector3d<float>& center, float radius,
                           unsigned int segments, const glitch::video::SColor& color);
    bool checkVehicleProximity(std::vector<Vehicle*, GameAllocator<Vehicle*> >& vehicles);
    LevelObject* checkForDespawn(LevelObject* object);
    static unsigned int CreateMaterialRenderer(const char* name, E_CUSTOM_MATERIAL_TYPE type);

// near line 1837: void GS3DStuff::streamingUpdate(int elapsed)
// Finds the nearest slow vehicle with a free door in reach of the player,
// updates the near-cover and near-car HUD hints and records the vehicle the
// near line 2481: void makeMaterialSolid(boost::intrusive_ptr<glitch::video::CMaterial> material)
    vertexState.flags = 20;

// near line 2743: void drawBox(const glitch::core::aabbox3d<float>& box, const glitch::video::SCol
