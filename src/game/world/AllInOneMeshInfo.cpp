// Reconstructed from Miami retail assembly.
// Partial Miami ABI views: AllInOneDefinition keeps mesh names in a vector at
// +20; AllInOneInfo owns a scene node (+4), a vector (+8) and two
// polymorphic helpers (+48/+52).

extern "C" char* strstr(const char* text, const char* pattern);
void CustomFree(void* pointer, int hint);

namespace glitch {
class IReferenceCounted {
public:
    void drop() const;

private:
    int referenceCount;
};

namespace scene {
class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void slot0();
};
} // namespace scene
} // namespace glitch

template<class T> class GameVector {
public:
    ~GameVector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }
    const T& operator[](unsigned int n) const { return start[n]; }

    T* start;
    T* finish;
    T* endOfStorage;
};

class AllInOneDefinition {
public:
    int GetMeshIdx(const char* name) const;

private:
    unsigned char unknown0[20];
    GameVector<const char*> meshNames; // +20
};

int AllInOneDefinition::GetMeshIdx(const char* name) const
{
    for (unsigned int i = 0; i < meshNames.size(); ++i) {
        if (strstr(name, meshNames[i]))
            return i;
    }
    return -1;
}

class AllInOneHelper {
public:
    virtual ~AllInOneHelper();
};

class AllInOneInfo {
public:
    ~AllInOneInfo();

private:
    int unknown0;
    glitch::scene::ISceneNode* node; // +4
    GameVector<int> entries;         // +8
    unsigned char unknown20[28];
    AllInOneHelper* helperA;         // +48
    AllInOneHelper* helperB;         // +52
};

AllInOneInfo::~AllInOneInfo()
{
    delete helperB;
    helperB = 0;
    delete helperA;
    helperA = 0;
    node->drop();
}
