// Reconstructed from Miami retail assembly (Car, Helicopter and Moto
// loadExplosion overrides). No WCH counterpart exists for these bodies.
// Retail binds these WEAK (header-inline overrides); the weak attribute keeps
// that binding for out-of-line definitions.

static const char carExplosionAnimation[] = "./anim_car_explode.bdae";
static const char helicopterExplosionAnimation[] = "./anim_heli_explode.bdae";
static const char motoExplosionAnimation[] = "./anim_bike_explode.bdae";

class Vehicle {
public:
    void loadExplosion(const char* animation);
};

class Car : public Vehicle {
public:
    void loadExplosion();
};

class Helicopter : public Vehicle {
public:
    void loadExplosion();
};

class Moto : public Vehicle {
public:
    void loadExplosion();
};

__attribute__((weak)) void Car::loadExplosion()
{
    Vehicle::loadExplosion(carExplosionAnimation);
}

__attribute__((weak)) void Helicopter::loadExplosion()
{
    Vehicle::loadExplosion(helicopterExplosionAnimation);
}

__attribute__((weak)) void Moto::loadExplosion()
{
    Vehicle::loadExplosion(motoExplosionAnimation);
}
