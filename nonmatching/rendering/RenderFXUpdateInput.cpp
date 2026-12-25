// Nonmatching fragment for src/game/rendering/menufx.cpp (unit tu-menufx). See RenderFXUpdateInput.md.
// It goes between RenderFX::SetFocus(const char*, int) and RenderFX::Update and needs two declarations:
//   class gameswf::character: const matrix& get_world_matrix() const;
//   class RenderFX:           void UpdateInput(int buttons, int index);

// The nearest button found so far in one direction.
struct NearestCharacter {
    float distance;
    gameswf::character* character;
};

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
                float weightX, weightY;
                float originX, originY;
                // Built in place, as in GetLocalPosition.
                unsigned int storage[6];
                const gameswf::matrix& world = *new (storage) gameswf::matrix(current->get_world_matrix());
                originX = world.m_[0][2];
                originY = world.m_[1][2];
                weightX = (buttons & 12) ? 1.0f : 10.0f;
                weightY = ((buttons & 1) || (buttons & 2)) ? 1.0f : 10.0f;
                const gameswf::array<gameswf::character*>& candidates =
                    FindCharacters(context, widgetButtonPrefix, 3);
                NearestCharacter up = {2147483648.0f, 0};
                NearestCharacter down = {2147483648.0f, 0};
                NearestCharacter left = {2147483648.0f, 0};
                NearestCharacter right = {2147483648.0f, 0};
                for (int i = 0; i < candidates.size(); ++i) {
                    NearestCharacter probe;
                    probe.character = candidates.m_buffer[i];
                    gameswf::matrix matrix = probe.character->get_world_matrix();
                    const float dx = (matrix.m_[0][2] - originX) * weightX;
                    const float dy = (matrix.m_[1][2] - originY) * weightY;
                    probe.distance = dx * dx + dy * dy;
                    if (dy < 0.0f && __builtin_fabsf(dy) > 0.0f && probe.distance < up.distance)
                        up = probe;
                    if (dy > 0.0f && __builtin_fabsf(dy) > 0.0f && probe.distance < down.distance)
                        down = probe;
                    if (dx < 0.0f && __builtin_fabsf(dx) > 0.0f && probe.distance < left.distance)
                        left = probe;
                    if (dx > 0.0f && __builtin_fabsf(dx) > 0.0f && probe.distance < right.distance)
                        right = probe;
                }

                if (buttons & 1) {
                    if (up.character) {
                        SetFocus(up.character, index);
                        return;
                    }
                }
                if (buttons & 2) {
                    if (down.character) {
                        SetFocus(down.character, index);
                        return;
                    }
                }
                if (buttons & 4) {
                    if (left.character) {
                        SetFocus(left.character, index);
                        return;
                    }
                }
                if (buttons & 8) {
                    if (right.character) {
                        SetFocus(right.character, index);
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
