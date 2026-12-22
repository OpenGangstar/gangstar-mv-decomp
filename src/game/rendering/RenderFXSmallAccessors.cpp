// Reconstructed from Miami retail assembly.

namespace gameswf { struct player_context; }

struct RenderFXCacheState {
    char pad0[152];
    bool m_renderCaching;               // +152
};

class RenderFX {
public:
    struct Controller {
        char data[40];
    };

    Controller* GetController(int index);
    void SetRenderCachingEnabled(bool enabled);
    gameswf::player_context* GetContext();

    char pad0[56];
    RenderFXCacheState* m_cache;        // +56
    char pad60[4];
    gameswf::player_context* m_context; // +64
    char pad68[20];
    Controller m_controllers[4];        // +88
};

RenderFX::Controller* RenderFX::GetController(int index)
{
    return &m_controllers[index];
}

void RenderFX::SetRenderCachingEnabled(bool enabled)
{
    m_cache->m_renderCaching = enabled;
}

gameswf::player_context* RenderFX::GetContext()
{
    return m_context;
}
