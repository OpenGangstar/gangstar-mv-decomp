// Fragment for the tu-menufx unit; RenderFXUpdateCursor.md lists the class changes it needs.

// Starts a cursor event for a character with an empty payload.
static inline void beginEvent(RenderFX::Event& event, gameswf::character* character, unsigned int type)
{
    event.payload.y = 0.0f;
    event.payload.x = 0.0f;
    event.payload.z = 0.0f;
    event.payload.unknown24 = 0;
    event.type = type;
    event.character = character;
    event.characterName = character->m_name.c_str();
    event.characterPath[0] = 0;
    event.payload.unknown28 = 0;
    event.consumed = false;
}

// Applies a cursor state to one controller: moves the cursor clip, finds the character under the
// cursor, and turns the changes of button and hit into focus, roll, drag, press and release events.
void RenderFX::UpdateCursor(Cursor& cursor, int index)
{
    if (static_cast<unsigned int>(index) >= 4)
        return;

    const float lastY = controllers[index].last.y;
    const float lastX = controllers[index].last.x;
    const int lastButtons = controllers[index].last.buttons;
    controllers[index].last = cursor;

    gameswf::point position(cursor.x, cursor.y);
    root->set_mouse(position);
    root->m_controller = index;
    root->screen_to_logical(position);
    const float x = position.x;
    const float y = position.y;

    if (controllers[index].third.get()) {
        gameswf::matrix matrix;
        matrix.concatenate_translation(x * 20.0f, y * 20.0f);
        matrix.set_scale_rotation(1.0f, 1.0f, cursor.rotation);
        controllers[index].third->set_matrix(matrix);
    }

    if (!controllers[index].enabled || !context
        || ((inputBehavior & 0x20) && controllers[index].fourth.get()))
        return;
    root->notify_mouse_state(static_cast<int>(x), static_cast<int>(y), 0);

    bool pressed = false;
    bool moved = false;
    bool released = false;
    if (!cursor.buttons) {
        if (lastButtons)
            released = true;
    } else {
        pressed = lastButtons == 0;
        if (cursor.x != lastX || cursor.y != lastY)
            moved = true;
    }

    gameswf::smart_ptr<gameswf::character> target(!(inputBehavior & 4)
        ? gameswf::smart_ptr<gameswf::character>(context)
        : gameswf::smart_ptr<gameswf::character>(root->m_flash_root));
    const gameswf::point input(x * 20.0f, y * 20.0f);
    gameswf::smart_ptr<gameswf::character> hit(target->get_topmost_mouse_entity(input.x, input.y));
    gameswf::smart_ptr<gameswf::character> previous(controllers[index].first.get());

    if (controllers[index].fifth.get()) {
        if ((inputBehavior & 0x80) && hit.get())
            SetFocus(hit.get(), index);
    } else {
        const bool focusOnHover = !(inputBehavior & 0x10);
        if (pressed || focusOnHover || ((inputBehavior & 0x80) && hit.get()))
            SetFocus(hit.get(), index);
    }
    if (pressed || released) {
        if (controllers[index].first.get() != controllers[index].fourth.get())
            controllers[index].fourth.set_ref(0);
    }
    if (controllers[index].fifth.get() && !CanHandleMouseEvent(controllers[index].fifth.get()))
        controllers[index].fifth.set_ref(0);

    if (previous.get() != controllers[index].first.get()) {
        if (controllers[index].second.get() && CanHandleMouseEvent(controllers[index].second.get())) {
            const gameswf::point point = GetLocalPosition(controllers[index].second.get(), x, y);
            Event event;
            beginEvent(event, controllers[index].second.get(), 9);
            event.payload.controller = index;
            event.payload.unknown24 = cursor.buttons;
            event.payload.x = point.x;
            event.payload.y = point.y;
            if (listener->CanHandleEvent(event))
                SendEvent(event);
        }
        if (hit.get() && CanHandleMouseEvent(hit.get())) {
            const gameswf::point point = GetLocalPosition(hit.get(), x, y);
            Event event;
            beginEvent(event, hit.get(), 8);
            event.payload.controller = index;
            event.payload.unknown24 = cursor.buttons;
            event.payload.x = point.x;
            event.payload.y = point.y;
            if (listener->CanHandleEvent(event))
                SendEvent(event);
        }
    }

    if (moved && controllers[index].first.get()) {
        if (controllers[index].first.get() == controllers[index].second.get()
            && hit.get() != controllers[index].first.get()
            && CanHandleMouseEvent(controllers[index].first.get())) {
            Event event;
            beginEvent(event, controllers[index].first.get(), 11);
            event.payload.controller = index;
            const gameswf::point point = GetLocalPosition(controllers[index].first.get(), x, y);
            event.payload.unknown24 = cursor.buttons;
            event.payload.x = point.x;
            event.payload.y = point.y;
            if (listener->CanHandleEvent(event))
                SendEvent(event);
        }
        if (controllers[index].first.get() != controllers[index].second.get()
            && hit.get() == controllers[index].first.get()
            && CanHandleMouseEvent(controllers[index].first.get())) {
            Event event;
            beginEvent(event, controllers[index].first.get(), 10);
            event.payload.controller = index;
            const gameswf::point point = GetLocalPosition(controllers[index].first.get(), x, y);
            event.payload.unknown24 = cursor.buttons;
            event.payload.x = point.x;
            event.payload.y = point.y;
            if (listener->CanHandleEvent(event))
                SendEvent(event);
        }
    }
    controllers[index].second.set_ref(hit.get());

    gameswf::smart_ptr<gameswf::character> focus(controllers[index].first.get());
    if (focus.get() && CanHandleMouseEvent(focus.get())) {
        gameswf::point point;
        const gameswf::matrix world = focus->get_world_matrix();
        gameswf::matrix inverse;
        inverse.set_inverse(world);
        inverse.transform(&point, input);
        if (pressed) {
            if ((inputBehavior & 1) || hit.get()) {
                if (!(inputBehavior & 0x40))
                    PlayAnim(focus.get(), pressedAnimation, 0);
                Event event;
                beginEvent(event, focus.get(), 4);
                event.payload.controller = index;
                event.payload.unknown24 = cursor.buttons;
                event.payload.x = point.x;
                event.payload.y = point.y;
                SendEvent(event);
                controllers[index].fifth.set_ref(focus.get());
            } else {
                ResetFocus(index);
            }
        } else if (released) {
            if (!(inputBehavior & 1) && hit.get() != focus.get()) {
                Event event;
                beginEvent(event, focus.get(), 7);
                event.payload.controller = index;
                event.payload.unknown24 = cursor.buttons;
                event.payload.x = point.x;
                event.payload.y = point.y;
                SendEvent(event);
                ResetFocus(index);
            } else {
                Event event;
                beginEvent(event, focus.get(), 6);
                event.payload.controller = index;
                event.payload.unknown24 = cursor.buttons;
                event.payload.x = point.x;
                event.payload.y = point.y;
                if (listener->CanHandleEvent(event)) {
                    bool animated = false;
                    if (!(inputBehavior & 0x40)) {
                        animated = PlayAnim(focus.get(), releasedAnimation, 0);
                        if (!animated)
                            animated = PlayAnim(focus.get(), clickedAnimation, 0);
                    }
                    SendEvent(event);
                    if (animated) {
                        controllers[index].fourth.set_ref(focus.get());
                    } else {
                        Event click;
                        beginEvent(click, focus.get(), 2);
                        click.payload.controller = index;
                        click.payload.x = point.x;
                        click.payload.y = point.y;
                        SendEvent(click);
                    }
                }
            }
            controllers[index].fifth.set_ref(0);
        } else if (moved) {
            if (!(inputBehavior & 0x40)) {
                Event event;
                beginEvent(event, focus.get(), 5);
                event.payload.controller = index;
                event.payload.unknown24 = cursor.buttons;
                event.payload.x = point.x;
                event.payload.y = point.y;
                SendEvent(event);
            }
            controllers[index].fifth.set_ref(focus.get());
        } else if (!(inputBehavior & 1) && !hit.get() && !controllers[index].fifth.get()) {
            ResetFocus(index);
        }
    }
}
