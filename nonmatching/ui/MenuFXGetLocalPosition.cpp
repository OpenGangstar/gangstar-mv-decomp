// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp (GetLocalPosition) and FlashMatrix.h.
// See src/game/world/WCH-LICENSE.txt. In Miami the matrix identity
// constructor and transform are inlined.

namespace gameswf {

struct point {
    point(float x = 0.0f, float y = 0.0f) : x(x), y(y) {}
    float x, y;
};

class matrix {
public:
    matrix() { set_identity(); }
    void set_identity()
    {
        __builtin_memset(&m_[0], 0, sizeof(m_));
        m_[0][0] = 1.0f;
        m_[1][1] = 1.0f;
    }
    void transform(point* result, const point& p) const
    {
        result->x = m_[0][0] * p.x + m_[0][1] * p.y + m_[0][2];
        result->y = m_[1][0] * p.x + m_[1][1] * p.y + m_[1][2];
    }
    void set_inverse(const matrix& original);

private:
    float m_[2][3];
};

class character {
public:
    const matrix& get_world_matrix();
};

}  // namespace gameswf

gameswf::point GetLocalPosition(gameswf::character* character, float x, float y)
{
    gameswf::point input(x * 20.0f, y * 20.0f);
    gameswf::point result;
    gameswf::matrix world = character->get_world_matrix();
    gameswf::matrix inverse;
    inverse.set_inverse(world);
    inverse.transform(&result, input);
    return result;
}
