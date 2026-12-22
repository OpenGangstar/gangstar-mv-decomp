// Reconstructed from Miami retail assembly.
// Picks a neon blink pattern from the time of day: fades in after
// gStartShowingNeonTime, fully on until gNeonTransition, fades out after
// it. When the pattern changes, refreshes the visibility byte of every
// neon segment in the batch mesh.

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;

    void* vtable;
    int referenceCount;
};
} // namespace glitch

namespace boost {
template<class T>
class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            ++px->referenceCount;
    }
    ~intrusive_ptr()
    {
        if (px)
            px->drop();
    }
    T* operator->() const
    {
        return px;
    }

    T* px;
};
} // namespace boost

struct NeonMaterialInfo {
    short type;
    unsigned short flags;
};

struct BatchMesh : public glitch::IReferenceCounted {
    char* segmentsBegin; // +8
    char* segmentsEnd; // +12
    unsigned char unknown16[96];
    int segmentStride; // +112
};

class Application {
public:
    static Application* GetInstance();
};

class GS3DStuff {
public:
    static BatchMesh* s_batchMesh;
};

bool IsNeonVisible(int& index);

extern float gStartShowingNeonTime;
extern float gStartHidingNeonTime;
extern float gNeonTransition;
extern char* gPattern;
extern int gPatternLength;

static inline int NeonPatternForTime(long long time)
{
    int pattern;
    const long long now = time % 86400000;
    const int showStart = (int)(gStartShowingNeonTime * 3600000.0f);
    const float transition = gNeonTransition;
    const int duration = (int)(gStartHidingNeonTime * 3600000.0f);
    if (__builtin_expect(now >= showStart && now < showStart + duration, 1)) {
        pattern = (int)((float)(now - showStart) / (float)duration * 5.0f) + 1;
    } else {
        const int hideStart = (int)(transition * 3600000.0f);
        if (now >= hideStart && now < hideStart + duration)
            pattern = 4 - (int)((float)(now - hideStart) / (float)duration * 5.0f);
        else if (now >= showStart && now < hideStart)
            pattern = 5;
        else
            pattern = 0;
    }

    return pattern;
}

class DayTime {
public:
    void UpdateNeonObjects();

    unsigned char unknown0[8];
    long long m_time; // +8
    unsigned char unknown16[20];
    int m_neonPattern; // +36
};

void DayTime::UpdateNeonObjects()
{
    static char sProgressivePattern[6][5] = {
        {0, 0, 0, 0, 0},
        {1, 0, 0, 0, 0},
        {1, 0, 1, 0, 0},
        {1, 0, 1, 0, 1},
        {0, 1, 0, 1, 1},
        {1, 1, 1, 1, 1},
    };

    Application::GetInstance();
    const int pattern = NeonPatternForTime(m_time);
    if (pattern != m_neonPattern) {
        gPattern = sProgressivePattern[pattern];
        gPatternLength = 5;
        boost::intrusive_ptr<BatchMesh> mesh(GS3DStuff::s_batchMesh);
        int index = 0;
        const int stride = mesh->segmentStride;
        for (char* segment = mesh->segmentsBegin; segment != mesh->segmentsEnd; segment += stride) {
            const int material = *reinterpret_cast<int*>(segment + 4);
            NeonMaterialInfo* info = *reinterpret_cast<NeonMaterialInfo**>(
                mesh->segmentsBegin + material * mesh->segmentStride + 44);
            if (!info)
                continue;
            if (info->type == 8) {
                if (info->flags & 16)
                    continue;
            } else if (info->type != 7) {
                continue;
            }
            segment[32] = IsNeonVisible(index);
        }
        m_neonPattern = pattern;
    }
}
