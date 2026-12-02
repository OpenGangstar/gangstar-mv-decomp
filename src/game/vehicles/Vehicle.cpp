// Partial declaration for the isolated, layout-independent accessor.
// The retail ABI establishes a 32-bit return value; the enum type is unknown.
class Vehicle
{
public:
    int getLeftEjectAnimation();
};

int Vehicle::getLeftEjectAnimation()
{
    return 147;
}
