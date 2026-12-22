// Reconstructed from Miami retail assembly.
// Akenine-Moller triangle/box overlap test (separating axis theorem):
// nine edge cross-product axes, the three box axes, then the triangle plane.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator-(const vector3d& o) const { return vector3d(X - o.X, Y - o.Y, Z - o.Z); }
    T& operator[](unsigned int i) { return *(&X + i); }
    const T& operator[](unsigned int i) const { return *(&X + i); }
    vector3d crossProduct(const vector3d& p) const
    {
        return vector3d(Y * p.Z - Z * p.Y, Z * p.X - X * p.Z, X * p.Y - Y * p.X);
    }
    T X, Y, Z;
};
}
}
typedef glitch::core::vector3d<float> vector3df;

bool planeBoxOverlap(const vector3df& normal, const vector3df& vert, const vector3df& maxbox);

#define X 0
#define Y 1
#define Z 2

#define FINDMINMAX(x0, x1, x2, min, max) \
    min = max = x0;                      \
    if (x1 < min) min = x1;              \
    if (x1 > max) max = x1;              \
    if (x2 < min) min = x2;              \
    if (x2 > max) max = x2;

#define AXISTEST_X01(a, b, fa, fb)                                \
    p0 = a * v0[Y] - b * v0[Z];                                   \
    p2 = a * v2[Y] - b * v2[Z];                                   \
    if (p0 < p2) { min = p0; max = p2; } else { min = p2; max = p0; } \
    rad = fa * boxhalfsize[Y] + fb * boxhalfsize[Z];              \
    if (rad < min || -rad > max) return false;

#define AXISTEST_X2(a, b, fa, fb)                                 \
    p0 = a * v0[Y] - b * v0[Z];                                   \
    p1 = a * v1[Y] - b * v1[Z];                                   \
    if (p0 < p1) { min = p0; max = p1; } else { min = p1; max = p0; } \
    rad = fa * boxhalfsize[Y] + fb * boxhalfsize[Z];              \
    if (rad < min || -rad > max) return false;

#define AXISTEST_Y02(a, b, fa, fb)                                \
    p0 = -a * v0[X] + b * v0[Z];                                  \
    p2 = -a * v2[X] + b * v2[Z];                                  \
    if (p0 < p2) { min = p0; max = p2; } else { min = p2; max = p0; } \
    rad = fa * boxhalfsize[X] + fb * boxhalfsize[Z];              \
    if (rad < min || -rad > max) return false;

#define AXISTEST_Y1(a, b, fa, fb)                                 \
    p0 = -a * v0[X] + b * v0[Z];                                  \
    p1 = -a * v1[X] + b * v1[Z];                                  \
    if (p0 < p1) { min = p0; max = p1; } else { min = p1; max = p0; } \
    rad = fa * boxhalfsize[X] + fb * boxhalfsize[Z];              \
    if (rad < min || -rad > max) return false;

#define AXISTEST_Z12(a, b, fa, fb)                                \
    p1 = a * v1[X] - b * v1[Y];                                   \
    p2 = a * v2[X] - b * v2[Y];                                   \
    if (p2 < p1) { min = p2; max = p1; } else { min = p1; max = p2; } \
    rad = fa * boxhalfsize[X] + fb * boxhalfsize[Y];              \
    if (rad < min || -rad > max) return false;

#define AXISTEST_Z0(a, b, fa, fb)                                 \
    p0 = a * v0[X] - b * v0[Y];                                   \
    p1 = a * v1[X] - b * v1[Y];                                   \
    if (p0 < p1) { min = p0; max = p1; } else { min = p1; max = p0; } \
    rad = fa * boxhalfsize[X] + fb * boxhalfsize[Y];              \
    if (rad < min || -rad > max) return false;

bool triBoxOverlap(const vector3df& boxcenter, const vector3df& boxhalfsize, const vector3df* triverts)
{
    vector3df v0, v1, v2;
    float min, max, p0, p1, p2, rad, fex, fey, fez;
    vector3df normal, e0, e1, e2;

    v0 = triverts[0] - boxcenter;
    v1 = triverts[1] - boxcenter;
    v2 = triverts[2] - boxcenter;

    e0 = v1 - v0;
    e1 = v2 - v1;
    e2 = v0 - v2;

    fex = __builtin_fabsf(e0[X]);
    fey = __builtin_fabsf(e0[Y]);
    fez = __builtin_fabsf(e0[Z]);
    AXISTEST_X01(e0[Z], e0[Y], fez, fey);
    AXISTEST_Y02(e0[Z], e0[X], fez, fex);
    AXISTEST_Z12(e0[Y], e0[X], fey, fex);

    fex = __builtin_fabsf(e1[X]);
    fey = __builtin_fabsf(e1[Y]);
    fez = __builtin_fabsf(e1[Z]);
    AXISTEST_X01(e1[Z], e1[Y], fez, fey);
    AXISTEST_Y02(e1[Z], e1[X], fez, fex);
    AXISTEST_Z0(e1[Y], e1[X], fey, fex);

    fex = __builtin_fabsf(e2[X]);
    fey = __builtin_fabsf(e2[Y]);
    fez = __builtin_fabsf(e2[Z]);
    AXISTEST_X2(e2[Z], e2[Y], fez, fey);
    AXISTEST_Y1(e2[Z], e2[X], fez, fex);
    AXISTEST_Z12(e2[Y], e2[X], fey, fex);

    FINDMINMAX(v0[X], v1[X], v2[X], min, max);
    if (min > boxhalfsize[X] || max < -boxhalfsize[X]) return false;

    FINDMINMAX(v0[Y], v1[Y], v2[Y], min, max);
    if (min > boxhalfsize[Y] || max < -boxhalfsize[Y]) return false;

    FINDMINMAX(v0[Z], v1[Z], v2[Z], min, max);
    if (min > boxhalfsize[Z] || max < -boxhalfsize[Z]) return false;

    normal = e0.crossProduct(e1);
    if (!planeBoxOverlap(normal, v0, boxhalfsize)) return false;
    return true;
}
