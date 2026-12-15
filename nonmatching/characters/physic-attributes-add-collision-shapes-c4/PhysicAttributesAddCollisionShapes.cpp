// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/characters/PhysicAttributes.cpp:2140.
// See WCH-LICENSE.txt. Nonmatching checkpoint C4 (4 of 6 attempts). Partial 32-bit call views only.
// Vector3.h adapted to glitch with external normalization and value operations.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h: partial three-component value interface only.
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.

namespace glitch {
namespace core {
template<class T> struct vector3d {
    T X, Y, Z;

    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& p) : X(p.X), Y(p.Y), Z(p.Z) {}

    vector3d operator-(const vector3d& p) const {
        return vector3d(X - p.X, Y - p.Y, Z - p.Z);
    }

    T dotProduct(const vector3d& p) const {
        return X * p.X + Y * p.Y + Z * p.Z;
    }

    vector3d& normalize();
};
}
}

namespace glitch {
namespace core {
template<class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template<class T> inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
}
}
using glitch::core::min_;
using glitch::core::max_;

typedef glitch::core::vector3d<float> Position;
typedef unsigned short Index;

struct PackedPosition {
    short x, y, z;
    Position unpack() const {
        return Position(x * 4, y * 4, z);
    }
};

/*
* Copyright (c) 2006-2007 Erin Catto http://www.gphysics.com
*
* This software is provided 'as-is', without any express or implied
* warranty.  In no event will the authors be held liable for any damages
* arising from the use of this software.
* Permission is granted to anyone to use this software for any purpose,
* including commercial applications, and to alter it and redistribute it
* freely, subject to the following restrictions:
* 1. The origin of this software must not be misrepresented; you must not
* claim that you wrote the original software. If you use this software
* in a product, an acknowledgment in the product documentation would be
* appreciated but is not required.
* 2. Altered source versions must be plainly marked as such, and must not be
* misrepresented as being the original software.
* 3. This notice may not be removed or altered from any source distribution.
*/
// Further altered Box2D 2.0.1 excerpts from WCH PhysicAttributes.cpp and
// Physics*.h. Only the Miami fields and stack definitions used here are modeled.
struct b2Vec2 {
    float x, y;
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
};

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

struct b2BodyDef {
    b2MassData massData;
    void* userData;
    b2Vec2 position;
    float angle, linearDamping, angularDamping;
    bool allowSleep, isSleeping, fixedRotation, isBullet;

    b2BodyDef() : userData(0), position(0, 0), angle(0), linearDamping(0),
                  angularDamping(0), allowSleep(true), isSleeping(false),
                  fixedRotation(false), isBullet(false) {
        massData.center = b2Vec2(0, 0);
        massData.mass = massData.I = 0;
    }
};

struct b2FilterData {
    unsigned short categoryBits, maskBits;
    short groupIndex;
};

enum b2ShapeType { e_unknownShape = -1, e_circleShape, e_polygonShape };

struct b2ShapeDef {
    b2ShapeType type;
    void* userData;
    float friction, restitution, density;
    bool isSensor;
    b2FilterData filter;

    b2ShapeDef() : type(e_unknownShape), userData(0), friction(0.2f),
                   restitution(0), density(0), isSensor(false) {
        filter.categoryBits = 1;
        filter.maskBits = 0xffff;
        filter.groupIndex = 0;
    }

    virtual ~b2ShapeDef() {}
};

struct b2PolygonDef : b2ShapeDef {
    b2Vec2 vertices[4];
    int vertexCount;

    b2PolygonDef() : vertexCount(0) {
        type = e_polygonShape;
    }
};

class b2Shape;
class b2Body {
public:
    unsigned char unknown00[4];
    b2Vec2 position;
    unsigned char unknown0c[0x40 - 0x0c];
    b2Vec2 linearVelocity;
    b2Shape* CreateShape(b2ShapeDef*);
};

class b2World {
public:
    b2Body* CreateBody(const b2BodyDef*);
};

class LevelObject;
struct Box2DUserInfo {
    LevelObject* owner;
    float low, high, unknown0c, unknown10;
    bool flag;
    void* context;
    float unknown1c, unknown20;

    Box2DUserInfo(LevelObject*, float, float, float, float, bool, void*, float, float);
};

void* CustomAlloc(unsigned int, const char*, int, int);
inline void* operator new(unsigned int, void* memory) { return memory; }

struct PhysicInfo {
    unsigned char unknown00[0x44];
    Position position;
    unsigned char unknown50[0x5c - 0x50];
    b2Body* bodies[12];
    unsigned char unknown8c[0xd0 - 0x8c];
};

class PhysicAttributes {
public:
    int index;
    b2Body* moving;
    unsigned char unknown08[0x30 - 8];
    PhysicInfo* info;
    int infoCount;

    static Index* s_cliffVertexKeyMap;
    static Index* s_cliffTriMap;
    static Index** s_heightmapIndex;
    static PackedPosition* s_heightmapPosition;
    static Index*** s_neighbors;
    static int MATERIAL_TYPE_CLIFF;
    static b2World* s_world;

    void AddCollisionShapes(int slot, unsigned short vertex);
};

typedef char PackedSize[sizeof(PackedPosition) == 6 ? 1 : -1];
typedef char InfoStride[sizeof(PhysicInfo) == 0xd0 ? 1 : -1];
typedef char UserSize[sizeof(Box2DUserInfo) == 36 ? 1 : -1];
typedef char BodyDefinitionSize[sizeof(b2BodyDef) == 44 ? 1 : -1];
typedef char PolygonSize[sizeof(b2PolygonDef) == 68 ? 1 : -1];

void PhysicAttributes::AddCollisionShapes(int slot, unsigned short vertex) {
    const int count = s_cliffVertexKeyMap[vertex * 2 + 1];
    const Index start = s_cliffVertexKeyMap[vertex * 2];
    Position first, second, third, direction;
    b2Vec2 pointA, pointB;

    for (int t = 0; t < count; ++t) {
        const Index triangle = s_cliffTriMap[start + t];
        if (triangle == 0xffff)
            continue;

        const Index* indices = s_heightmapIndex[MATERIAL_TYPE_CLIFF];
        int vertexIndex = 0;
        for (; vertexIndex < 3; ++vertexIndex)
            if (indices[triangle + vertexIndex] == vertex)
                break;

        first = s_heightmapPosition[indices[triangle + vertexIndex]].unpack();
        second = s_heightmapPosition[indices[triangle + (vertexIndex + 1) % 3]].unpack();
        third = s_heightmapPosition[indices[triangle + (vertexIndex + 2) % 3]].unpack();
        const Position edge1 = first - second;
        const Position edge2 = third - second;
        const Position normal = Position(
            -edge1.Y * edge2.Z + edge1.Z * edge2.Y,
            -edge1.Z * edge2.X + edge2.Z * edge1.X,
            -edge1.X * edge2.Y + edge1.Y * edge2.X).normalize();
        if (normal.dotProduct(info[slot].position - first) < 0.0f)
            continue;
        if (moving) {
            const b2Vec2 velocity = moving->linearVelocity;
            if (normal.dotProduct(Position(velocity.x, velocity.y, 0.0f)) > 0.0f)
                continue;
        }

        for (int edge = 0; edge < 2; ++edge) {
            // Retail repeats the neighbour test in both edge arms (WCH switch form).
            switch (edge) {
            case 0:
                direction = first - second;
                pointA = b2Vec2(second.X, second.Y);
                pointB = b2Vec2(first.X, first.Y);
                if ((s_neighbors[MATERIAL_TYPE_CLIFF][vertexIndex][Index(triangle / 3u)] >> 13) ==
                    MATERIAL_TYPE_CLIFF)
                    continue;
                break;
            case 1:
                direction = third - first;
                pointA = b2Vec2(first.X, first.Y);
                pointB = b2Vec2(third.X, third.Y);
                if ((s_neighbors[MATERIAL_TYPE_CLIFF][(vertexIndex + 2) % 3][Index(triangle / 3u)] >> 13) ==
                    MATERIAL_TYPE_CLIFF)
                    continue;
                break;
            }

            const b2Vec2 position(pointA.x / 100.0f, pointA.y / 100.0f);
            PhysicInfo* const entries = info;
            for (int i = 0; i < infoCount; ++i) {
                for (int b = 0; b < 12; ++b) {
                    b2Body* old = entries[i].bodies[b];
                    if (!old)
                        break;
                    if (position.x == old->position.x && position.y == old->position.y)
                        goto nextEdge;
                }
            }

            {
                direction = Position(-direction.Y, direction.X, 0.0f);
                direction.normalize();
                const b2Vec2 delta(pointB.x - pointA.x, pointB.y - pointA.y);
                const float scale = infoCount > 1 ? 300.0f : 200.0f;
                if (!((delta.x * delta.x + delta.y * delta.y) / 10000.0f > 0.0004f))
                    continue;
                if (!(normal.dotProduct(direction) > 0.0f))
                    continue;

                b2BodyDef body;
                body.position = position;
                // Irrlicht-style reference helpers keep the selected addresses,
                // so first/second/third stay in memory as in retail.
                const float minimumHeight = min_(min_(second.Z, first.Z), third.Z);
                const float maximumHeight = max_(third.Z, max_(first.Z, second.Z));

                // The meaning of the all-ones context pointer remains unknown.
                void* storage = CustomAlloc(sizeof(Box2DUserInfo),
                    "..\\..\\..\\project_vs2008/..\\sources\\Game\\World\\PhysicAttributes.cpp", 3508, 0);
                body.userData = new (storage) Box2DUserInfo(0, minimumHeight, maximumHeight,
                    0.0f, 0.0f, false, reinterpret_cast<void*>(~0u), 0.0f, 0.0f);
                b2Body* created = s_world->CreateBody(&body);

                b2PolygonDef shape;
                shape.vertices[0] = b2Vec2(0, 0);
                shape.vertices[1] = b2Vec2(scale * -direction.X / 100.0f,
                                           scale * -direction.Y / 100.0f);
                shape.vertices[2] = b2Vec2((delta.x - scale * direction.X) / 100.0f,
                                           (delta.y - scale * direction.Y) / 100.0f);
                shape.vertices[3] = b2Vec2(delta.x / 100.0f, delta.y / 100.0f);
                shape.vertexCount = 4;
                shape.density = 1.0f;
                shape.filter.categoryBits = 0;
                shape.filter.maskBits = 0xffff;
                shape.filter.groupIndex = static_cast<short>(index + 1);
                created->CreateShape(&shape);

                for (int b = 0; b < 12; ++b) {
                    if (!entries[slot].bodies[b]) {
                        entries[slot].bodies[b] = created;
                        break;
                    }
                }
                // Also leave the triangle on full capacity. Both exits destroy
                // the local polygon. No release of the body or user data here.
                break;
            }
        nextEdge:;
        }
    }
}

