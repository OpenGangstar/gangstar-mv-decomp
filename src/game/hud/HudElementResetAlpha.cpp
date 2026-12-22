// Reconstructed from Miami retail assembly.
// resetAlpha clears the global sprite colour used for faded HUD drawing.

class ASprite {
public:
    static unsigned int s_global_color;
};

class HudElement {
public:
    void resetAlpha() const;
};

void HudElement::resetAlpha() const
{
    ASprite::s_global_color = 0;
}
