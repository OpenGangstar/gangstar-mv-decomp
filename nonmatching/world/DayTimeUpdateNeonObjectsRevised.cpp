// Reconstructed from Miami retail assembly; near miss, see the last section of
// DayTimeUpdateNeonObjects.md. Fragment: it was compiled inside src/game/world/DayTime.cpp, after
// DayTime::stateChange. Besides the declarations below it needs glitch::IReferenceCounted with an
// inline grab() and an out-of-line drop() const, GS3DStuff::s_batchMesh and the three extern floats
// gStartShowingNeonTime, gStartHidingNeonTime and gNeonTransition.

struct NeonMaterialInfo {
    short type;
    unsigned short flags;
};

struct BatchSegment {
    int unknown0;
    int material;                  // +4
    unsigned char unknown8[32 - 8];
    bool visible;                  // +32
    unsigned char unknown33[44 - 33];
    NeonMaterialInfo* info;        // +44
};

// Reference-counted batch mesh; segments are segmentStride bytes apart.
class BatchMesh : public glitch::IReferenceCounted {
public:
    BatchSegment* getSegment(int index) const
    {
        return reinterpret_cast<BatchSegment*>(segmentsBegin + index * segmentStride);
    }

    char* segmentsBegin;           // +8
    char* segmentsEnd;             // +12
    unsigned char unknown16[96];
    int segmentStride;             // +112
};

inline void intrusive_ptr_add_ref(BatchMesh* object) { object->grab(); }
inline void intrusive_ptr_release(BatchMesh* object) { object->drop(); }

class Application {
public:
    static Application* GetInstance();
};

// Picks the neon blink pattern for the time of day. The signs light up in five steps during
// gNeonTransition hours after gStartShowingNeonTime and go out the same way after
// gStartHidingNeonTime. A new pattern refreshes the visibility of every neon segment.
void DayTime::UpdateNeonObjects()
{
    static signed char sProgressivePattern[6][5] = {
        {0, 0, 0, 0, 0},
        {1, 0, 0, 0, 0},
        {1, 0, 1, 0, 0},
        {1, 0, 1, 0, 1},
        {0, 1, 0, 1, 1},
        {1, 1, 1, 1, 1},
    };

    Application::GetInstance();
    const long long now = time % 86400000;
    const int showStart = (int)(gStartShowingNeonTime * 3600000.0f);
    const float hideTime = gStartHidingNeonTime;
    const int duration = (int)(gNeonTransition * 3600000.0f);
    unsigned int pattern;
    if (__builtin_expect(now >= showStart && now < showStart + duration, 1)) {
        pattern = (int)((float)(now - showStart) / (float)duration * 5.0f) + 1;
    } else {
        const int hideStart = (int)(hideTime * 3600000.0f);
        if (now >= hideStart && now < hideStart + duration)
            pattern = 4 - (int)((float)(now - hideStart) / (float)duration * 5.0f);
        else if (now > hideStart + duration && now < showStart)
            pattern = 0;
        else
            pattern = 5;
    }
    if (currentHour != pattern) {
        gPattern = sProgressivePattern[pattern];
        gPatternLength = 5;
        boost::intrusive_ptr<BatchMesh> mesh(GS3DStuff::s_batchMesh);
        int index = 0;
        const int stride = mesh->segmentStride;
        for (char* it = mesh->segmentsBegin; it != mesh->segmentsEnd; it += stride) {
            BatchSegment* segment = reinterpret_cast<BatchSegment*>(it);
            NeonMaterialInfo* info = mesh->getSegment(segment->material)->info;
            if (info && (info->type == 8 || info->type == 7) && !(info->flags & 16))
                segment->visible = IsNeonVisible(index);
        }
        currentHour = pattern;
    }
}
