// Research reconstruction of Miami Vehicle::getClosestEntryPoint. WCH has
// no matching function; the vector helpers follow WCH's irr::core::vector3d.
namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X;
    T Y;
    T Z;

    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
};
typedef vector3d<float> vector3df;
}
namespace scene {
class ISceneNode {
public:
    core::vector3df getAbsolutePosition() const;
};
}
}

class Character {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual glitch::core::vector3df getPosition() const;
    virtual void slotB0();
    virtual void slotB1();
    virtual void slotB2();
    virtual void slotB3();
    virtual void slotB4();
    virtual void slotB5();
    virtual void slotB6();
    virtual int getEntryKind() const;
};

class Vehicle {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual bool canEnterFromSide(int side, int kind);

    int getClosestEntryPoint(const Character& character);

private:
    unsigned char before150[0x150 - 4];
    glitch::scene::ISceneNode* leftDoorNode;
    glitch::scene::ISceneNode* rightDoorNode;
};

int Vehicle::getClosestEntryPoint(const Character& character)
{
    int result = 0;
    glitch::core::vector3df position = character.getPosition();
    if (leftDoorNode && rightDoorNode) {
        glitch::core::vector3df left = leftDoorNode->getAbsolutePosition();
        glitch::core::vector3df right = rightDoorNode->getAbsolutePosition();
        left.Z = 0.0f;
        position.Z = 0.0f;
        right.Z = 0.0f;
        float leftDistance = position.getDistanceFromSQ(left);
        float rightDistance = position.getDistanceFromSQ(right);
        bool leftOpen = canEnterFromSide(0, character.getEntryKind());
        bool rightOpen = canEnterFromSide(1, character.getEntryKind());
        if (!leftOpen)
            result = rightOpen;
        else if (leftDistance > rightDistance || !rightOpen)
            result = 2;
        else
            result = 1;
    }
    return result;
}
