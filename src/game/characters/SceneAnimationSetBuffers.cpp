// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only: the vector stands in for the engine's
// std::vector with a glitch allocator; reserve/resize are the shared
// out-of-line instantiations.

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
namespace core {
template<class T, memory::E_MEMORY_HINT Hint = memory::EMH_DEFAULT> class SAllocator {
};
}
}

namespace std {
template<class T, class Allocator> class vector {
public:
    bool empty() const { return finish == start; }
    unsigned int size() const { return finish - start; }
    void reserve(unsigned int count);
    void resize(unsigned int count, const T& value = T());

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

typedef std::vector<unsigned char, glitch::core::SAllocator<unsigned char> > BlendingBuffer;

namespace glitch {
namespace collada {
class CSceneNodeAnimatorBlender;
struct CSceneNodeAnimatorBlenderDispatch {
    void* unknown0[30];
    unsigned int (*getBlendingBufferSize)(CSceneNodeAnimatorBlender*); // +120
};
class CSceneNodeAnimatorBlender {
public:
    const CSceneNodeAnimatorBlenderDispatch* dispatch;
    unsigned char unknown4[0x28 - 0x4];
    std::vector<void*, core::SAllocator<void*> > animators; // +40
};
}
}

class SceneAnimationSet {
public:
    BlendingBuffer& getBlendingBuffer(int index, glitch::collada::CSceneNodeAnimatorBlender* blender);

private:
    unsigned char unknown0[0x8];
    BlendingBuffer buffers[1]; // +8
};

BlendingBuffer& SceneAnimationSet::getBlendingBuffer(int index,
    glitch::collada::CSceneNodeAnimatorBlender* blender)
{
    BlendingBuffer& buffer = buffers[index];
    if (buffer.empty()) {
        unsigned int size = blender->animators.size()
            * blender->dispatch->getBlendingBufferSize(blender);
        buffer.reserve(size);
        buffer.resize(size, 0);
    }
    return buffer;
}
