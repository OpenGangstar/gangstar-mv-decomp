// Reconstructed from Miami retail assembly (Car and Helicopter
// Reconstructed from Miami retail assembly (Car and Moto loadExplosion
// overrides; Helicopter's moved to tu-helicopter). No WCH counterpart exists for these bodies.
// Retail binds these WEAK (header-inline overrides); the weak attribute keeps
// that binding for out-of-line definitions.


class Vehicle {
public:
    void loadExplosion(const char* animation);
};

class Car : public Vehicle {
public:
    void loadExplosion();
};

