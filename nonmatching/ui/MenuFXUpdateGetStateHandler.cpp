// Nonmatching fragment for src/game/rendering/menufx.cpp (tu-menufx); see MenuFXUpdateGetStateHandler.md.

// struct gameswf::smart_ptr_proxy:
    void set_ref(weak_proxy* proxy)
    {
        if (proxy != m_ptr) {
            if (m_ptr)
                m_ptr->drop_ref();
            m_ptr = proxy;
            if (m_ptr)
                ++m_ptr->refCount;
        }
    }

// template struct gameswf::weak_ptr:
    T* get_ptr_set()
    {
        if (m_ptr && !m_proxy.m_ptr->alive) {
            m_proxy.set_ref(0);
            m_ptr = 0;
        }
        return m_ptr;
    }
    T* operator->()
    {
        if (m_ptr && !m_proxy.m_ptr->alive) {
            m_proxy.set_ref(0);
            m_ptr = 0;
        }
        return m_ptr;
    }

// class gameswf::character, before m_name:
    weak_ptr<character> m_parent;  // +0x3c

void MenuFX::Update(int elapsed, bool render)
{
    RenderFX::Update(elapsed, render);
    if (stateStack.size() > 0)
        stateStack[stateStack.size() - 1]->Update(elapsed);
    for (int index = stateStack.size() - 2; index >= 0; --index) {
        if (stateStack[index]->firstCharacter->m_visible)
            stateStack[index]->UpdateBackground(elapsed);
    }
    for (int index = 0; index < registeredStates.size(); ++index) {
        State* state = registeredStates[index];
        if (state->status != 2 || state->firstCharacter->get_play_state() != 1)
            continue;
        if (!registeredStates[index]->firstCharacter.get_ptr()->m_visible)
            continue;
        if (controllers[0].fourth.get() || controllers[1].fourth.get() || controllers[2].fourth.get() || controllers[3].fourth.get())
            continue;
        registeredStates[index]->firstCharacter->m_visible = false;
    }
}

MenuFX::State* MenuFX::GetStateHandler(gameswf::character* character)
{
    for (int index = stateStack.size() - 1; index >= 0; --index) {
        gameswf::character* current = character;
        while (current) {
            if (stateStack[index]->firstCharacter.get_ptr_set() == current)
                return stateStack[index];
            current = current->m_parent.get_ptr_set();
        }
    }
    return GetCurrentState();
}
