// SceneAnimationSet lifetime, animator factories and the shared COLLADA
// database table. Reconstructed from Miami retail assembly.
// The four 12-byte members at +8 free their first word with GlitchFree; their
// real type is not yet recovered. CAnimationSet slot names are placeholders
// at the retail byte offsets 0x2c and 0x38.

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);
void GlitchFree(void* pointer);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

// Retail line numbers are passed explicitly; this file does not keep the
// original line layout.
#define SCENE_NEW(line) new("..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\SceneAnimationSet.cpp", (line), 1)

namespace glitch {

class IReferenceCounted {
public:
    IReferenceCounted() : referenceCount(1) {}
    virtual ~IReferenceCounted();
    bool drop() const;

private:
    mutable int referenceCount;
};

namespace collada {

class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

class CColladaDatabase {
public:
    CColladaDatabase(const char* file, CColladaFactory* factory);
    ~CColladaDatabase();

    static CColladaFactory DefaultFactory;

private:
    unsigned char unobserved[8];
};

class CAnimationSet : public IReferenceCounted {
public:
    CAnimationSet()
        : unknown08(0), unknown0c(0), unknown10(0), unknown14(0), unknown18(0),
          unknown1c(0), unknown20(0), unknown24(0), unknown28(0), unknown2c(0),
          unknown30(0), unknown34(0), unknown38(0), unknown40(0), unknown44(0),
          unknown48(0), unknown4c(0), unknown50(0), unknown54(0), unknown58(0),
          unknown5c(0), unknown60(0), unknown64(0)
    {
    }
    virtual ~CAnimationSet();
    virtual void slot2(); virtual void slot3(); virtual void slot4();
    virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10();
    virtual void addDatabase(CColladaDatabase* database);   // +0x2c
    virtual void slot12(); virtual void slot13();
    virtual void finalize();                                 // +0x38

private:
    int unknown08, unknown0c, unknown10, unknown14, unknown18, unknown1c;
    int unknown20, unknown24, unknown28, unknown2c, unknown30, unknown34;
    int unknown38, unknown3c, unknown40, unknown44, unknown48, unknown4c;
    int unknown50, unknown54, unknown58, unknown5c, unknown60, unknown64;
};

}  // namespace collada
}  // namespace glitch

class CustomSceneNodeAnimatorSnapShot {
public:
    explicit CustomSceneNodeAnimatorSnapShot(glitch::collada::CAnimationSet* set);

private:
    unsigned char unobserved[0x78];
};

class CustomSceneNodeAnimatorSet {
public:
    explicit CustomSceneNodeAnimatorSet(glitch::collada::CAnimationSet* set);

private:
    unsigned char unobserved[0x70];
};

struct SceneAnimationBuffer {
    void* data;
    int size;
    int capacity;

    SceneAnimationBuffer() : data(0), size(0), capacity(0) {}
    ~SceneAnimationBuffer()
    {
        if (data)
            GlitchFree(data);
    }
};

class SceneAnimationSet {
public:
    explicit SceneAnimationSet(int database);
    virtual ~SceneAnimationSet();

    CustomSceneNodeAnimatorSnapShot* createSceneNodeAnimatorSnapShot();
    CustomSceneNodeAnimatorSet* createSceneNodeAnimatorSet();

    static glitch::collada::CColladaDatabase* getColladaDatabase(int index, const char* file);
    static void destroyColladaDatabase();

    static glitch::collada::CColladaDatabase* s_colladaDatabase[2];

private:
    glitch::collada::CAnimationSet* animationSet;   // +0x4
    SceneAnimationBuffer buffers[4];                // +0x8
};

SceneAnimationSet::SceneAnimationSet(int database)
    : animationSet(SCENE_NEW(27) glitch::collada::CAnimationSet())
{
    animationSet->addDatabase(s_colladaDatabase[database]);
    animationSet->finalize();
}

SceneAnimationSet::~SceneAnimationSet()
{
    if (animationSet)
        animationSet->drop();
}

CustomSceneNodeAnimatorSnapShot* SceneAnimationSet::createSceneNodeAnimatorSnapShot()
{
    return SCENE_NEW(52) CustomSceneNodeAnimatorSnapShot(animationSet);
}

CustomSceneNodeAnimatorSet* SceneAnimationSet::createSceneNodeAnimatorSet()
{
    return SCENE_NEW(46) CustomSceneNodeAnimatorSet(animationSet);
}

glitch::collada::CColladaDatabase* SceneAnimationSet::getColladaDatabase(int index, const char* file)
{
    if (!s_colladaDatabase[index])
        s_colladaDatabase[index] = SCENE_NEW(13) glitch::collada::CColladaDatabase(
            file, &glitch::collada::CColladaDatabase::DefaultFactory);
    return s_colladaDatabase[index];
}

void SceneAnimationSet::destroyColladaDatabase()
{
    for (int i = 0; i < 2; ++i) {
        delete s_colladaDatabase[i];
        s_colladaDatabase[i] = 0;
    }
}
