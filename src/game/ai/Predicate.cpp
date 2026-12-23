// Predicate.cpp: Miami translation unit (retail file symbol index 4638).
// Reconstructed from the Miami retail assembly.
// The static initializer sets glitch::ps::vHalf, a static of a shared engine header.
//
// Predicate::evaluate runs a prefix expression that is stored as a list of ints: values below
// 0 are literals, 1..22 are operators and values from 23 on are non-negative literals
// (value - 23). The operator and target names are descriptive.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

extern "C" long lrand48();

class LevelObject {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void aiSetSource(LevelObject* object);
    virtual LevelObject* aiGetSource() const;         // slot 6 (+0x18)
    virtual void aiSetDestination(LevelObject* object);
    virtual LevelObject* aiGetDestination() const;    // slot 8 (+0x20)
    virtual void aiSetTarget(LevelObject* object);
    virtual LevelObject* aiGetTarget() const;         // slot 10 (+0x28)
    virtual void aiSetVehicle(LevelObject* object);
    virtual LevelObject* aiGetVehicle() const;        // slot 12 (+0x30)
    virtual int getProperty(int id) const;            // slot 13 (+0x34)
};

class Predicate {
public:
    enum Operator {
        And = 1,
        Or,
        Xor,
        Not,
        BitAnd,
        BitOr,
        BitXor,
        BitNot,
        Less,
        LessEqual,
        Equal,
        GreaterEqual,
        Greater,
        Add,
        Subtract,
        Multiply,
        Divide,
        Negate,
        Modulo,
        Random,
        Target,
        Property,
        FirstLiteral
    };

    static int evaluate(int*& program, const LevelObject* object, bool skip);
};

// Evaluates the expression at program and moves program past it. With skip set the operands are
// only stepped over: properties are not read and no random number is drawn.
int Predicate::evaluate(int*& program, const LevelObject* object, bool skip)
{
    int value = *program++;
    if (value >= 0) {
        if (value < FirstLiteral) {
            switch (value) {
            case Property: {
                int id = *program++ - FirstLiteral;
                if (skip)
                    return id;
                return object->getProperty(id);
            }
            case Target:
                switch (evaluate(program, object, skip)) {
                case 1:
                    object = object->aiGetSource();
                    break;
                case 2:
                    object = object->aiGetDestination();
                    break;
                case 3:
                    object = object->aiGetTarget();
                    break;
                case 4:
                    object = object->aiGetVehicle();
                    break;
                }
                return evaluate(program, object, skip);
            case Random: {
                int range = evaluate(program, object, skip);
                if (skip)
                    return range;
                return lrand48() % range;
            }
            case Modulo: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left % right;
            }
            case Negate:
                return -evaluate(program, object, skip);
            case Divide: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left / right;
            }
            case Multiply: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                value = left * right;
                break;
            }
            case Subtract: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left - right;
            }
            case Add: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left + right;
            }
            case Greater: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left > right;
            }
            case GreaterEqual: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left >= right;
            }
            case Equal: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left == right;
            }
            case LessEqual: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left <= right;
            }
            case Less: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left < right;
            }
            case BitNot:
                return ~evaluate(program, object, skip);
            case BitXor: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left ^ right;
            }
            case BitOr: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left | right;
            }
            case BitAnd: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return left & right;
            }
            case Not:
                return !evaluate(program, object, skip);
            case Xor: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                return (left && !right) || (!left && right);
            }
            case Or: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip || left);
                return left || right;
            }
            case And: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip || !left);
                return left && right;
            }
            default:
                return 0;
            }
            return value;
        }
        value -= FirstLiteral;
    }
    return value;
}
