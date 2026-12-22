// Reconstructed from Miami retail assembly.
// BLOCKED: Vehicle::InitNPCEngineSounds 0x3466c4; see VehicleNPCEngineSounds.md.

class Vehicle
{
public:
    void InitNPCEngineSounds(int type);

    char m_pad0[0xcc];
    int m_engineSound;      // 0xcc
    int m_engineSound2;     // 0xd0
};

void Vehicle::InitNPCEngineSounds(int type)
{
    switch (type)
    {
    case 0:
        m_engineSound = 125;
        m_engineSound2 = 126;
        break;
    case 1:
        m_engineSound = 163;
        m_engineSound2 = 164;
        break;
    case 2:
        m_engineSound = 161;
        m_engineSound2 = 162;
        break;
    case 3:
        m_engineSound = 165;
        m_engineSound2 = 166;
        break;
    case 4:
        m_engineSound = 141;
        m_engineSound2 = 142;
        break;
    case 5:
        m_engineSound = 155;
        m_engineSound2 = 156;
        break;
    case 6:
        m_engineSound = 157;
        m_engineSound2 = 158;
        break;
    case 7:
        m_engineSound = 143;
        m_engineSound2 = 144;
        break;
    case 8:
        m_engineSound = 129;
        m_engineSound2 = 130;
        break;
    case 9:
        m_engineSound = 133;
        m_engineSound2 = 134;
        break;
    case 10:
        m_engineSound = 131;
        m_engineSound2 = 132;
        break;
    case 11:
        m_engineSound = 153;
        m_engineSound2 = 154;
        break;
    case 12:
        m_engineSound = 127;
        m_engineSound2 = 128;
        break;
    case 13:
        m_engineSound = 151;
        m_engineSound2 = 152;
        break;
    }
}
