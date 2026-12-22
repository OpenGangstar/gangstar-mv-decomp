// Reconstructed from Miami retail assembly. Kept apart from
// VehicleSimpleQueries.cpp because it calls isLowVehicle.

class Vehicle {
public:
    bool isLowVehicle() const;
    bool isHiVehicle() const;
};

bool Vehicle::isHiVehicle() const { return !isLowVehicle(); }
