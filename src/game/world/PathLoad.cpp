// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Path.cpp:97, Path.h and ObjectData.h. MIT notice in src/game/world/WCH-LICENSE.txt.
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
namespace collada {
class CColladaFactory;
}
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
}
}

class DataStream;

namespace Structs {
struct SVector3 {
    int X, Y, Z;
    void Read(DataStream&);
};
struct GameObjectHeader {
    int type;
    char* name;
};
struct GameObjectBasic : GameObjectHeader {
    int flags;
    int list;
    int unknown16;
    int highlight;
    char* sceneName;
    char* nodeName;
    int poolSize;
    SVector3 position;
    SVector3 rotation;
    int unknown60;
    void Read(DataStream&) __attribute__((weak));
};
struct Path : GameObjectBasic {
    int count;
    int* values;
};

typedef char BasicExtent[sizeof(GameObjectBasic) == 64 ? 1 : -1];
typedef char PathExtent[sizeof(Path) == 72 ? 1 : -1];
}

// Isolated declarations for the observed zero-adjustment base call. The
// selected method accesses serialized input fields rather than Path storage.
class LevelObject {
public:
    void Load(const Structs::GameObjectBasic&, glitch::collada::CColladaFactory*);
};
class Transformation : public LevelObject {};
class Path : public Transformation {
public:
    void Load(const Structs::Path&, glitch::collada::CColladaFactory*);

private:
    void addWaypoint(glitch::core::vector3d<float> point);
};

void Path::Load(const Structs::Path& data, glitch::collada::CColladaFactory*)
{
    LevelObject::Load(data, 0);
    for (int i = 0; i < data.count / 3; ++i) {
        const int* values = data.values;
        const int coordinateIndex = 3 * i;
        const float y = static_cast<float>(values[coordinateIndex + 1]);
        const float z = static_cast<float>(values[coordinateIndex + 2]);
        const float x = static_cast<float>(values[coordinateIndex]);
        addWaypoint(glitch::core::vector3d<float>(x, y, z));
    }
    delete[] data.values;
}
