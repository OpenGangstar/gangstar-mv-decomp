// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp:990-1003. See src/game/world/WCH-LICENSE.txt.
// gameswf matrix helpers follow the public-domain tu-testbed gameswf_types
// (concatenate_translation, get_x_scale, get_y_scale, get_determinant).
//
// Miami differences, from retail assembly: the character's placement matrix
// is reached through a pointer at +92 and the new matrix is applied with
// gameswf::character::set_matrix instead of an in-place copy.

namespace gameswf {

inline float infinite_to_fzero(float value)
{
    if (value >= -3.40282347e+38f && value <= 3.40282347e+38f)
        return value;
    return 0.0f;
}

extern "C" float sqrtf(float value);

class matrix {
public:
    // Value-initialised (cleared) array, then the identity rows.
    matrix() : m_()
    {
        m_[0][0] = 1;
        m_[0][1] = 0;
        m_[0][2] = 0;
        m_[1][1] = 1;
    }
    void concatenate_translation(float tx, float ty)
    {
        m_[0][2] = infinite_to_fzero(m_[0][0] * tx + m_[0][1] * ty + m_[0][2]);
        m_[1][2] = infinite_to_fzero(m_[1][0] * tx + m_[1][1] * ty + m_[1][2]);
    }
    float get_determinant() const
    {
        return m_[0][0] * m_[1][1] - m_[1][0] * m_[0][1];
    }
    float get_x_scale() const
    {
        float scale = sqrtf(m_[0][0] * m_[0][0] + m_[0][1] * m_[0][1]);
        if (get_determinant() < 0.0f)
            scale = -scale;
        return scale;
    }
    float get_y_scale() const
    {
        return sqrtf(m_[1][1] * m_[1][1] + m_[1][0] * m_[1][0]);
    }
    float get_rotation() const;
    void set_scale_rotation(float x_scale, float y_scale, float rotation);

    float m_[2][3];
};

class character {
public:
    void set_matrix(const matrix& value);
};

}

namespace {
// Character view: current placement matrix pointer at +92.
struct CharacterPlacement {
    unsigned char prefix[92];
    gameswf::matrix* placement;
};
}

class RenderFX {
public:
    void SetPosition(gameswf::character* character, int x, int y);
};

void RenderFX::SetPosition(gameswf::character* character, int x, int y)
{
    if (!character)
        return;

    const gameswf::matrix* original = reinterpret_cast<CharacterPlacement*>(character)->placement;
    gameswf::matrix placement;
    placement.concatenate_translation(20.0f * x, 20.0f * y);
    placement.set_scale_rotation(original->get_x_scale(), original->get_y_scale(),
                                 original->get_rotation());
    character->set_matrix(placement);
}
