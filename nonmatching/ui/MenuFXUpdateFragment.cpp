// Nonmatching fragment for src/game/rendering/menufx.cpp (tu-menufx); see MenuFXUpdateFragment.md.

// smart_ptr_proxy::set_ref is in the unit.

// template struct gameswf::weak_ptr:
    T* operator->()
    {
        if (m_ptr && !m_proxy.m_ptr->alive) {
            m_proxy.set_ref(0);
            m_ptr = 0;
        }
        return m_ptr;
    }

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
