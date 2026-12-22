// Reconstructed from Miami retail assembly.
// CustomSkyBoxSceneNode's base-object destructor (D2, VTT-driven: glitch
// ISceneNode derives virtually from IAttributeExchangingObject, which
// derives virtually from IReferenceCounted). It frees the 256 cell vectors
// at +0x134. It detaches and drops the two sky billboard nodes (+0x12c and
// +0x130; ISceneNode subobject at +4, remove() is slot 26). Then it
// destroys the texture-name string, both materials, the city vertex
// heights and the ISceneNode base. Member names are inferred from use.

namespace std { class __node_alloc { public: static void _M_deallocate(void* p, unsigned int n); }; }
void operator delete(void* pointer);

template <typename T>
struct StlAllocator {
    static void deallocate(T* pointer, unsigned int count)
    {
        const unsigned int bytes = count * sizeof(T);
        if (bytes > 128)
            ::operator delete(pointer);
        else
            std::__node_alloc::_M_deallocate(pointer, bytes);
    }
};

template <typename T>
struct CellVector {
    ~CellVector()
    {
        if (start)
            StlAllocator<T>::deallocate(start, endOfStorage - start);
    }
    T* start;
    T* finish;
    T* endOfStorage;
};

struct ShortString {
    ~ShortString()
    {
        if (endOfStorage != staticBuffer + 16 && start)
            StlAllocator<char>::deallocate(start, endOfStorage - start);
    }
    union {
        char* start;
        char staticBuffer[16];
    };
    char* finish;
    char* endOfStorage;
};

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    void drop() const;
    int referenceCount;
};

namespace io {
class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes();
    virtual void deserializeAttributes();
};
}

namespace video { class CMaterial; }
namespace core { template <typename T> struct vector2d { T X; T Y; }; }

namespace scene {
class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual ~ISceneNode();
    unsigned char unknown4[0x12c - 4];
};

class ISceneNodeView {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25();
    virtual void remove();   // slot 26
};

class SkyBillboardPrimary {
public:
    virtual void primarySlot0();
};

class SkyBillboardNode : public SkyBillboardPrimary, public ISceneNodeView,
                         public virtual io::IAttributeExchangingObject {
};
}
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr();
private:
    T* px;
};
}

namespace std {
template <class T>
class allocator {};
template <class T, class A = allocator<T> >
class vector {
public:
    ~vector();
private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

class CustomSkyBoxSceneNode : public glitch::scene::ISceneNode {
public:
    ~CustomSkyBoxSceneNode();

    glitch::scene::SkyBillboardNode* sunNode;    // +0x12c
    glitch::scene::SkyBillboardNode* moonNode;   // +0x130
    CellVector<void*>* cells[256];               // +0x134
    std::vector<glitch::core::vector2d<float> > cityVertexHeights;   // +0x534
    unsigned char unknown540[0x558 - 0x540];
    boost::intrusive_ptr<glitch::video::CMaterial> nightMaterial;   // +0x558
    boost::intrusive_ptr<glitch::video::CMaterial> material;        // +0x55c
    unsigned char unknown560[0x574 - 0x560];
    ShortString textureName;                                        // +0x574
};

CustomSkyBoxSceneNode::~CustomSkyBoxSceneNode()
{
    for (int i = 0; i < 256; ++i) {
        delete cells[i];
        cells[i] = 0;
    }
    if (sunNode) {
        sunNode->remove();
        sunNode->drop();
        sunNode = 0;
    }
    if (moonNode) {
        moonNode->remove();
        moonNode->drop();
        moonNode = 0;
    }
}
