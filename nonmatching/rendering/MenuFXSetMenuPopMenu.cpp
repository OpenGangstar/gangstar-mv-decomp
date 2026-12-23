// Nonmatching fragment for src/game/rendering/menufx.cpp (tu-menufx); see MenuFXSetMenuPopMenu.md.
// Add the members to the classes named in the comments, then the functions around SwitchMenu/PushMenu.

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

// template struct gameswf::weak_ptr; get_ptr() const is out of line in retail, and the existing inline
// get_ptr() is renamed get_ptr_reset():
    T* get_ptr() const;
    template <class S>
    S* get_ptr_reset_as() { return static_cast<S*>(get_ptr_reset()); }
    // Three separate callers keep set_ref out of the early inliner; see the note.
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
    template <class S>
    S* get_ptr_inline_as()
    {
        if (m_ptr && !m_proxy.m_ptr->alive) {
            m_proxy.set_ref(0);
            m_ptr = 0;
        }
        return static_cast<S*>(m_ptr);
    }

// namespace gameswf, after class character:
class sprite_character : public character {
};

// class RenderFX:
    bool hasInputBehavior(int flag) const { return (inputBehavior & flag) == flag; }

// class MenuFX:
    State* topState() const { return stateStack[stateStack.m_size - 1]; }

static const char hideAnimation[] = "hide";         // 0x5c4b3c
static const char showAnimation[] = "show";         // 0x5c4b44
static const char focusInAnimation[] = "focus_in";  // 0x5c81a4

// Bit 8 of the input behavior word follows the menu change with the sprites' enabled flags,
// bit 0x40 skips the menu animations. Retail tests the next menu's sprite before it disables
// the current one.
void MenuFX::SetMenu(const char* name, bool push)
{
    State* next = GetState(name);
    if (!next)
        return;

    if (stateStack.m_size > 0) {
        State* current = topState();
        current->LostFocus();
        if (!push)
            current->Hide();
        if (!(inputBehavior & 0x40)) {
            if (push && PlayAnim(current->firstCharacter.get_ptr(), focusOutAnimation, 0))
                current->status = 4;
            else if (PlayAnim(current->firstCharacter.get_ptr(), hideAnimation, 0))
                current->status = 2;
        }
        current->secondCharacter = controllers[0].first.get();
        if (hasInputBehavior(8) && next->firstCharacter->is(2))
            current->firstCharacter.get_ptr_reset_as<gameswf::sprite_character>()->m_enabled = false;
    }

    if (!push)
        stateStack.resize(stateStack.m_size - 1);
    stateStack.push_back(next);
    next->firstCharacter->m_visible = true;
    if (hasInputBehavior(8) && next->firstCharacter.get_ptr_reset()->is(2))
        next->firstCharacter.get_ptr_reset_as<gameswf::sprite_character>()->m_enabled = true;
    SetContext(next->firstCharacter.get_ptr_set());
    if (!(inputBehavior & 0x40))
        PlayAnim(next->firstCharacter.get_ptr_reset(), showAnimation, 0);
    if (hasInputBehavior(1))
        SetFocusDefault();
    next->Show();
    next->GotFocus();
    next->status = 1;
}

void MenuFX::PopMenu()
{
    topState()->LostFocus();
    topState()->Hide();
    if (!(inputBehavior & 0x40))
        PlayAnim(topState()->firstCharacter.get_ptr_set(), hideAnimation, 0);
    topState()->status = 2;
    if (hasInputBehavior(8) && topState()->firstCharacter->is(2))
        topState()->firstCharacter.get_ptr_inline_as<gameswf::sprite_character>()->m_enabled = false;

    SetContext(reinterpret_cast<FlashCharacterRoot*>(root.get())->flashRoot);
    stateStack.resize(stateStack.m_size - 1);
    if (stateStack.m_size > 0) {
        topState()->firstCharacter->m_visible = true;
        if (hasInputBehavior(8) && topState()->firstCharacter.get_ptr_reset()->is(2))
            topState()->firstCharacter.get_ptr_reset_as<gameswf::sprite_character>()->m_enabled = true;
        SetContext(topState()->firstCharacter.get_ptr_set());
        if (!(inputBehavior & 0x40)) {
            if (!PlayAnim(topState()->firstCharacter.get_ptr_reset(), focusInAnimation, 0))
                PlayAnim(topState()->firstCharacter.get_ptr(), showAnimation, 0);
        }
        if (hasInputBehavior(1) && topState()->secondCharacter.get_ptr_reset()) {
            ResetFocus(0);
            SetFocus(topState()->secondCharacter.get_ptr_reset(), 0);
        }
        topState()->GotFocus();
        topState()->status = 3;
    }
}
