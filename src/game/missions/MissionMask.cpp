// Mission chapter/mission bit masks with glf assertions.
// Reconstructed from Miami retail assembly.
// The TU also carries glitch::ps::vHalf from the particle headers, which
// precedes the assertion once-flags in the TU's .bss.

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X;
    T Y;
    T Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

namespace glf {
int Assert(const char* file, int line, const char* expression, ...);
}

#define GLF_ASIZEOF(a) (sizeof(a) / sizeof((a)[0]))
#define MISSION_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\Mission.cpp"
#define GLF_ASSERT_AT(line, cond)                                         \
    do {                                                                  \
        static bool isIgnoreAssert = false;                               \
        if (!isIgnoreAssert && !(cond)) {                                 \
            if (glf::Assert(MISSION_FILE, line, #cond) == 1)              \
                isIgnoreAssert = true;                                    \
        }                                                                 \
    } while (0)

class Mission {
public:
    void setMissionInMissionMask(int chapter, int mission, int step);
    int getMissionMask(int chapter, int mission) const;

    unsigned char unknown0[144];
    int m_missionMask[8];         // +144
};

int Mission::getMissionMask(int chapter, int mission) const
{
    GLF_ASSERT_AT(195, chapter-1 >= 0 && chapter-1 < GLF_ASIZEOF(m_missionMask));
    return (m_missionMask[chapter - 1] >> ((mission - 1) * 5)) & 31;
}

void Mission::setMissionInMissionMask(int chapter, int mission, int step)
{
    GLF_ASSERT_AT(202, chapter-1 >= 0 && chapter-1 < GLF_ASIZEOF(m_missionMask));
    m_missionMask[chapter - 1] |= 1 << ((mission - 1) * 5 + (step - 1));
}
