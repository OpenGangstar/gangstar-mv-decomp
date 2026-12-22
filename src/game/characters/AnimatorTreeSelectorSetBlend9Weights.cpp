// AnimatorTreeSelector::setBlend9Weights(int, float, float), Miami reconstruction.
// Reconstructed from Miami retail assembly (no WCH counterpart). Partial ABI view only.
// The eight 2D sectors pick two directional clips around the base clip and weight them by the
// barycentric coordinates of (x, y) in the triangle spanned by their unit directions.

class AnimatorTreeSelector {
public:
    void setBlend9Weights(int base, float x, float y);
    void setAnimatorClip(int animator, int clip);
    void setBlenderWeight(int blender, int index, float weight);
};

void AnimatorTreeSelector::setBlend9Weights(int base, float x, float y)
{
    const int back = base - 1;
    const int left = base + 1;
    const int backLeft = base + 2;
    const int frontLeft = base + 3;
    const int right = base + 4;
    const int backRight = base + 5;
    const int frontRight = base + 6;
    const int front = base + 7;

    const float sx = x < 0.0f ? -1.0f : 1.0f;
    const float sy = y < 0.0f ? -1.0f : 1.0f;
    const float side = sx * y - sy * x;

    float ax, ay, bx, by;
    if (x >= 0.0f) {
        if (y >= 0.0f) {
            if (side >= 0.0f) {
                setAnimatorClip(2, frontRight);
                setAnimatorClip(3, front);
                ax = 1.0f; ay = 1.0f; bx = 0.0f; by = 1.0f;
            } else {
                setAnimatorClip(2, right);
                setAnimatorClip(3, frontRight);
                ax = 1.0f; ay = 0.0f; bx = 1.0f; by = 1.0f;
            }
        } else {
            if (side >= 0.0f) {
                setAnimatorClip(2, right);
                setAnimatorClip(3, backRight);
                ax = 1.0f; ay = 0.0f; bx = 1.0f; by = -1.0f;
            } else {
                setAnimatorClip(2, backRight);
                setAnimatorClip(3, back);
                ax = 1.0f; ay = -1.0f; bx = 0.0f; by = -1.0f;
            }
        }
    } else {
        if (y >= 0.0f) {
            if (side >= 0.0f) {
                setAnimatorClip(2, left);
                setAnimatorClip(3, frontLeft);
                ax = -1.0f; ay = 0.0f; bx = -1.0f; by = 1.0f;
            } else {
                setAnimatorClip(2, frontLeft);
                setAnimatorClip(3, front);
                ax = -1.0f; ay = 1.0f; bx = 0.0f; by = 1.0f;
            }
        } else {
            if (side >= 0.0f) {
                setAnimatorClip(2, backLeft);
                setAnimatorClip(3, back);
                ax = -1.0f; ay = -1.0f; bx = 0.0f; by = -1.0f;
            } else {
                setAnimatorClip(2, left);
                setAnimatorClip(3, backLeft);
                ax = -1.0f; ay = 0.0f; bx = -1.0f; by = -1.0f;
            }
        }
    }

    const float det = ax * by - ay * bx;
    const float u = (by * x - bx * y) / det + 0.01f;
    const float v = (-ay * x + ax * y) / det - 0.01f;
    setBlenderWeight(1, 0, u + v);
    setBlenderWeight(1, 1, 1.0f - (u + v));
    setBlenderWeight(2, 0, u);
    setBlenderWeight(2, 1, v);
}
