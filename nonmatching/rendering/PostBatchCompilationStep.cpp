// Reconstructed from Miami retail assembly.
// PostBatchCompilationStep links neon source segments to their target
// segments after a batch mesh has been compiled. For each entry
// (source name, target name) in g_neonSourceTarget, both names are looked
// up in the segment-name map. That lookup is GCC's IPA-CP clone .clone.13
// of map<string, unsigned int>::operator[], with the map argument folded
// away, declared here through an asm label. The source index selects a
// segment directly. The target index goes through the mesh's
// (buffer, offset) table and the per-buffer first-segment field. When both
// sides exist, the target segment is added to the source's SSegmentExt.
// The STLport tree iterator increment is written inline because retail
// inlines it. Mesh field names are placeholders.

namespace glitch { namespace scene {
class CBatchMesh {
public:
    struct SSegment;
    struct SSegmentRef {
        int buffer;
        int offset;
    };
    struct SBufferInfo {
        unsigned char unknown0[12];
        unsigned short firstSegment;   // +12
        unsigned char unknown14[6];
    };

    unsigned char unknown0[8];
    unsigned char* segments;           // +8
    unsigned char unknown12[8];
    SSegmentRef* segmentRefs;          // +20
    unsigned char unknown24[8];
    SBufferInfo* buffers;              // +32
    unsigned char unknown36[76];
    int segmentStride;                 // +112
};
} }

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr& other);
    ~intrusive_ptr();
    T* operator->() const { return px; }
private:
    T* px;
};
}

struct SSegmentExt {
    void AddTarget(glitch::scene::CBatchMesh::SSegment* segment);
};

struct NeonString {
    unsigned char storage[24];
};

struct NeonNodeBase {
    int color;
    NeonNodeBase* parent;
    NeonNodeBase* left;
    NeonNodeBase* right;
};

struct NeonNode : NeonNodeBase {
    NeonString first;    // source segment name
    NeonString second;   // target segment name
};

struct NeonMap {
    NeonNodeBase header;
    int count;
};

extern NeonMap g_neonSourceTarget;

unsigned int& SegmentIndex(const NeonString& name)
    __asm__("_ZNSt3mapISsjSt4lessISsESaISt4pairIKSsjEEEixISsEERjRKT_.clone.13");

static inline NeonNodeBase* NextNode(NeonNodeBase* node)
{
    if (node->right != 0) {
        node = node->right;
        while (node->left != 0)
            node = node->left;
    } else {
        NeonNodeBase* parent = node->parent;
        while (parent->right == node) {
            node = parent;
            parent = parent->parent;
        }
        if (node->right != parent)
            node = parent;
    }
    return node;
}

void PostBatchCompilationStep(boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh)
{
    glitch::scene::CBatchMesh* batch = mesh.operator->();
    for (NeonNodeBase* it = g_neonSourceTarget.header.left; it != &g_neonSourceTarget.header; it = NextNode(it)) {
        NeonNode* node = static_cast<NeonNode*>(it);
        unsigned int source = SegmentIndex(node->first);
        unsigned int& target = SegmentIndex(node->second);
        SSegmentExt* ext = *reinterpret_cast<SSegmentExt**>(batch->segments + source * batch->segmentStride + 44);
        const glitch::scene::CBatchMesh::SSegmentRef& ref = batch->segmentRefs[target];
        glitch::scene::CBatchMesh::SSegment* segment = reinterpret_cast<glitch::scene::CBatchMesh::SSegment*>(
            batch->segments + (batch->buffers[ref.buffer].firstSegment + ref.offset) * batch->segmentStride);
        if (ext && segment)
            ext->AddTarget(segment);
    }
}
