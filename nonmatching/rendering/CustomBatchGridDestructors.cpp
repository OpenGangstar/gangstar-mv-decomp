// Reconstructed from Miami retail assembly.
// CCustomBatchGridSceneNode's complete-object and deleting destructors (D1,
// D0) and their _ZTv0_n24_/_ZTv0_n12_ virtual-base thunks. The destructor
// is implicit (weak in retail; the class vtable is emitted with its key
// function in CCustomBatchGridSceneNode.cpp). It destroys the node's
// vectors and two view-callback members, then runs the inline
// CBatchGridSceneNodeTmpl<CBatchSceneNode, CBatchMesh> destructor, which
// frees the cell array (12-byte cells whose buffers go to GlitchFree) and a
// second array, and calls the CBatchSceneNode base destructor.
// The grid base is modelled as a plain class: only its inline destructor is
// used here, through CCustomBatchGridSceneNode's VTT. Virtual lists are
// sized to retail's vtables: ISceneNode 300 bytes, IMeshSceneNode 308,
// CBatchSceneNode and CCustomBatchGridSceneNode 328 (IReferenceCounted
// group at +316). Member and virtual names are placeholders inferred from
// offsets and the destructor calls.

void GlitchFree(void* pointer);
void operator delete(void* pointer);
namespace std { class __node_alloc { public: static void _M_deallocate(void* p, unsigned int n); }; }

template <typename T>
struct WordBuffer {
    ~WordBuffer()
    {
        if (start) {
            const unsigned int bytes = (endOfStorage - start) * sizeof(T);
            if (bytes > 128)
                ::operator delete(start);
            else
                std::__node_alloc::_M_deallocate(start, bytes);
        }
    }
    T* start;
    T* finish;
    int unknown8;
    int unknownC;
    T* endOfStorage;
};

template <class T> class GameAllocator {};

namespace std {
template <class T> class allocator {};
template <class T1, class T2> struct pair { T1 first; T2 second; };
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

namespace boost { template <class T> class intrusive_ptr { T* px; }; }

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete() {}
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
namespace core {
template <typename T> struct vector2d { T X; T Y; };
template <typename T> struct position2d { T X; T Y; };
}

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
};

class IMeshSceneNode : public ISceneNode {
public:
    virtual void m0();
    virtual void m1();
};

class CBatchSceneNode : public IMeshSceneNode {
public:
    virtual ~CBatchSceneNode();
    virtual void b0();
    virtual void b1();
    virtual void b2();
    virtual void b3();
    virtual void b4();
    unsigned char unknown4[0x180 - 4];
};

class CBatchMesh { public: struct SSegment; };

struct SGridCell {
    ~SGridCell()
    {
        if (data)
            GlitchFree(data);
    }
    void* data;
    int unknown4;
    int unknown8;
};

class CBatchGridSceneNodeTmpl : public CBatchSceneNode {
public:
    virtual ~CBatchGridSceneNodeTmpl()
    {
        delete[] cells;
        delete[] visible;
    }
    SGridCell* cells;        // +0x180
    unsigned char* visible;  // +0x184
};
}
}

class CCustomBatchGridSceneNode : public glitch::scene::CBatchGridSceneNodeTmpl {
public:
    class IViewCallback {
    public:
        virtual ~IViewCallback() {}
        virtual void in(int x0, int y0, int x1, int y1);   // key function, defined elsewhere
        virtual void out(int x0, int y0, int x1, int y1);
        int unknown4;
        int unknown8;
    };

    virtual void s0();   // key function placeholder, defined elsewhere
    virtual __attribute__((used)) ~CCustomBatchGridSceneNode() {}

    IViewCallback toProcess;                                                   // +0x188
    IViewCallback toDelete;                                                    // +0x194
    std::vector<glitch::core::vector2d<int> > cellsA;                          // +0x1a0
    std::vector<glitch::core::vector2d<int> > cellsB;                          // +0x1ac
    unsigned char unknown1b8[0x1c4 - 0x1b8];
    WordBuffer<void*> pending;                                                 // +0x1c4
    std::vector<std::vector<glitch::scene::CBatchMesh::SSegment*,
                            GameAllocator<glitch::scene::CBatchMesh::SSegment*> >,
                GameAllocator<std::vector<glitch::scene::CBatchMesh::SSegment*,
                                          GameAllocator<glitch::scene::CBatchMesh::SSegment*> > > >
        segmentLists;                                                          // +0x1d8
    std::vector<std::vector<std::pair<int, boost::intrusive_ptr<glitch::video::CMaterial> > > >
        materialLists;                                                         // +0x1e4
    unsigned char unknown1f0[0x1f8 - 0x1f0];
    std::vector<glitch::core::position2d<int> > loaded;                        // +0x1f8
    std::vector<glitch::core::position2d<int> > released;                      // +0x204
};
