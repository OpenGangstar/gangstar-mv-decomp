// Reconstructed from Miami retail assembly.
//
// Constructors only. operator() is the key function and is defined elsewhere,
// so the vtable and the header-inline destructors stay external.

namespace glitch {
namespace scene {
class CSceneManager;
class CBatchMesh;
struct SCompileInfo;
class ISegmentCompileCallback {
public:
    virtual ~ISegmentCompileCallback() {}
    virtual void operator()(CBatchMesh* mesh, void* segment, const SCompileInfo& info) = 0;
};
}
}

void operator delete(void*) throw();

struct SCustomBatchCompileCallback : public glitch::scene::ISegmentCompileCallback {
    SCustomBatchCompileCallback(glitch::scene::CSceneManager* manager);
    virtual ~SCustomBatchCompileCallback() {}
    virtual void operator()(glitch::scene::CBatchMesh* mesh, void* segment, const glitch::scene::SCompileInfo& info);

    glitch::scene::CSceneManager* m_manager; // +4
};

SCustomBatchCompileCallback::SCustomBatchCompileCallback(glitch::scene::CSceneManager* manager)
    : m_manager(manager)
{
}
