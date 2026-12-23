// Nonmatching fragment for src/game/rendering/menufx.cpp (unit tu-menufx). See RenderFXUpdateInput.md.
// It goes between RenderFX::SetFocus(const char*, int) and RenderFX::Update and needs two declarations:
//   class gameswf::character: const matrix& get_world_matrix() const;
//   class RenderFX:           void UpdateInput(int buttons, int index);

// Reports the pressed buttons to the listener, moves the focus to the nearest button in the
// pressed direction (the other axis weighs ten times more), and starts the click animation.
void RenderFX::UpdateInput(int buttons, int index)
{
    gameswf::smart_ptr<gameswf::character> current(controllers[index].first.get());
    if (current.get()) {
        if (!buttons)
            return;
        if (!controllers[index].fourth.get()) {
            Event event;
            event.payload.y = 0.0f;
            event.payload.x = 0.0f;
            event.payload.z = 0.0f;
            event.payload.unknown24 = 0;
            event.character = current.get();
            event.type = 3;
            event.characterName = current->m_name.c_str();
            event.characterPath[0] = 0;
            event.consumed = false;
            event.payload.unknown28 = buttons;
            event.payload.controller = index;
            SendEvent(event);
            if (!event.consumed) {
                gameswf::matrix world = current->get_world_matrix();
                const float originX = world.m_[0][2];
                const float originY = world.m_[1][2];
                const float weightX = (buttons & 12) ? 1.0f : 10.0f;
                const float weightY = ((buttons & 1) || (buttons & 2)) ? 1.0f : 10.0f;
                const gameswf::array<gameswf::character*>& candidates =
                    FindCharacters(context, widgetButtonPrefix, 3);
                gameswf::character* up = 0;
                gameswf::character* down = 0;
                gameswf::character* left = 0;
                gameswf::character* right = 0;
                float upDistance = 2147483648.0f;
                float downDistance = 2147483648.0f;
                float leftDistance = 2147483648.0f;
                float rightDistance = 2147483648.0f;
                for (int i = 0; i < candidates.size(); ++i) {
                    gameswf::character* candidate = candidates.m_buffer[i];
                    gameswf::matrix matrix = candidate->get_world_matrix();
                    const float dx = (matrix.m_[0][2] - originX) * weightX;
                    const float dy = (matrix.m_[1][2] - originY) * weightY;
                    const float distance = dx * dx + dy * dy;
                    if (dy < 0.0f && __builtin_fabsf(dy) > 0.0f && distance < upDistance) {
                        upDistance = distance;
                        up = candidate;
                    }
                    if (dy > 0.0f && __builtin_fabsf(dy) > 0.0f && downDistance > distance) {
                        downDistance = distance;
                        down = candidate;
                    }
                    if (dx < 0.0f && __builtin_fabsf(dx) > 0.0f && leftDistance > distance) {
                        leftDistance = distance;
                        left = candidate;
                    }
                    if (dx > 0.0f && __builtin_fabsf(dx) > 0.0f && distance < rightDistance) {
                        rightDistance = distance;
                        right = candidate;
                    }
                }

                if (buttons & 1) {
                    if (up) {
                        SetFocus(up, index);
                        return;
                    }
                }
                if (buttons & 2) {
                    if (down) {
                        SetFocus(down, index);
                        return;
                    }
                }
                if (buttons & 4) {
                    if (left) {
                        SetFocus(left, index);
                        return;
                    }
                }
                if (buttons & 8) {
                    if (right) {
                        SetFocus(right, index);
                        return;
                    }
                }
                if ((buttons & 16) && listener && !(inputBehavior & 0x40)) {
                    PlayAnim(current.get(), "clicked", 0);
                    controllers[index].fourth.set_ref(current.get());
                }
            }
        }
    }
}
