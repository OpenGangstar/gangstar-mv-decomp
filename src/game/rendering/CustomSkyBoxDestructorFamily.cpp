// Reconstructed from Miami retail assembly.
// CustomSkyBoxSceneNode's complete-object and deleting destructors (D1,
// D0) and their _ZTv0_n24_/_ZTv0_n12_ virtual-base thunks. The body and
// members are the ones in CustomSkyBoxDestructor.cpp (unit
// custom-skybox-destructor credits the D2, which is an uncredited extra
// here). D1 also runs the inline IAttributeExchangingObject and
// IReferenceCounted destructors, so both are inline here, and the virtual
// lists are sized to retail's 308-byte vtable (IReferenceCounted group at
// +296). An undefined s0 override keeps the class vtable out of this
// object. Virtual names are placeholders.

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
    virtual ~IReferenceCounted() {}
    virtual void onDelete() {}
    void drop() const;
    int referenceCount;
};

namespace io {
class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes();
    virtual void deserializeAttributes();
    virtual ~IAttributeExchangingObject() {}
};
}

namespace video { class CMaterial; }
namespace core { template <typename T> struct vector2d { T X; T Y; }; }

namespace scene {
class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual ~ISceneNode();
    virtual void s0();
    virtual void s1();
    virtual void s2();
    virtual void s3();
    virtual void s4();
    virtual void s5();
    virtual void s6();
    virtual void s7();
    virtual void s8();
    virtual void s9();
    virtual void s10();
    virtual void s11();
    virtual void s12();
    virtual void s13();
    virtual void s14();
    virtual void s15();
    virtual void s16();
    virtual void s17();
    virtual void s18();
    virtual void s19();
    virtual void s20();
    virtual void s21();
    virtual void s22();
    virtual void s23();
    virtual void s24();
    virtual void s25();
    virtual void s26();
    virtual void s27();
    virtual void s28();
    virtual void s29();
    virtual void s30();
    virtual void s31();
    virtual void s32();
    virtual void s33();
    virtual void s34();
    virtual void s35();
    virtual void s36();
    virtual void s37();
    virtual void s38();
    virtual void s39();
    virtual void s40();
    virtual void s41();
    virtual void s42();
    virtual void s43();
    virtual void s44();
    virtual void s45();
    virtual void s46();
    virtual void s47();
    virtual void s48();
    virtual void s49();
    virtual void s50();
    virtual void s51();
    virtual void s52();
    virtual void s53();
    virtual void s54();
    virtual void s55();
    virtual void s56();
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
    virtual void s0();   // key function placeholder, defined elsewhere
    ~CustomSkyBoxSceneNode();
    virtual void setSkyColor();
    virtual void setNightState();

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
