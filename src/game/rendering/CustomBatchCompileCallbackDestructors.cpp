// Reconstructed from Miami retail assembly.
//
// The destructor is header-inline: retail keeps D1 and D0 as weak COMDAT
// copies and has no D2. `used` makes this translation unit emit them; the D2
// body is discarded. operator() is the key function, declared here without a
// body, so the vtable stays external.

void operator delete(void*) throw();

namespace glitch {
namespace scene {
class CBatchMesh;
struct SCompileInfo;
class ISegmentCompileCallback {
public:
    virtual ~ISegmentCompileCallback() {}
    virtual void operator()(CBatchMesh* mesh, void* segment, const SCompileInfo& info) = 0;
};
}
}

struct SCustomBatchCompileCallback : public glitch::scene::ISegmentCompileCallback {
    virtual __attribute__((used)) ~SCustomBatchCompileCallback() {}
    virtual void operator()(glitch::scene::CBatchMesh* mesh, void* segment, const glitch::scene::SCompileInfo& info);

    void* m_manager; // +4
};
