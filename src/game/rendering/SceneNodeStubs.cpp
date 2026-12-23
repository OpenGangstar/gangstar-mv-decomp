// Reconstructed from Miami retail assembly.

namespace glitch {
namespace video { struct SColor { unsigned char r, g, b, a; }; }
namespace scene {
};
}
}

}

class CustomSceneNodeAnimatorFilter {
public:
    void setFilter(int first, int second, bool enabled);

    void* vtable;
    int m_first;                        // +4
    int m_second;                       // +8
    bool m_enabled;                     // +12
};

class CustomSceneNodeAnimatorSnapShot {
public:
    void GetBufferFrom(CustomSceneNodeAnimatorSnapShot* other);
    void applyAnimationValues(unsigned int time);

    char pad0[104];
    void* m_buffer;                     // +104
};

