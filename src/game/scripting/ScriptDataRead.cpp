// Reconstructed from Miami retail assembly.
// Script command data records read their fields with StreamReader and then
// convert each stored value from little-endian order in place. The runtime
// endianness probe and byte reversal are inlined at every field.
// Record layouts are partial: the vptr is modelled as an opaque word and read
// is declared non-virtual so this unit emits no vtable.

class IStreamBase;

class StreamReader {
public:
    template<class T> static void readAs(IStreamBase* stream, T* value);
};

template<class T> inline void FromLittleEndian(T& value)
{
    int probe = 1;
    if (*reinterpret_cast<unsigned char*>(&probe) == 0) {
        unsigned char* first = reinterpret_cast<unsigned char*>(&value);
        unsigned char* last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

template<class T> inline void ReadField(IStreamBase* stream, T& value)
{
    StreamReader::readAs(stream, &value);
    FromLittleEndian(value);
}

namespace Data {

// Shared shape of the two-integer records.
#define DATA_TWO_INT_RECORD(Name)                     \
    class Name {                                      \
    public:                                           \
        void read(IStreamBase* stream);               \
                                                      \
    private:                                          \
        const void* dispatch;                         \
        int first;                                    \
        int second;                                   \
    };                                                \
                                                      \
    void Name::read(IStreamBase* stream)              \
    {                                                 \
        ReadField(stream, first);                     \
        ReadField(stream, second);                    \
    }

DATA_TWO_INT_RECORD(CamDefault)
DATA_TWO_INT_RECORD(CineFadeIn)
DATA_TWO_INT_RECORD(SystemPlaySfx)
DATA_TWO_INT_RECORD(SystemStopSfx)
DATA_TWO_INT_RECORD(TimeSet)
DATA_TWO_INT_RECORD(CineFadeOut)
DATA_TWO_INT_RECORD(HudHighlight)
DATA_TWO_INT_RECORD(MissionStart)
DATA_TWO_INT_RECORD(MissionObjective)
DATA_TWO_INT_RECORD(MissionChapterEndAchievement)
DATA_TWO_INT_RECORD(MissionStoreID)
DATA_TWO_INT_RECORD(ScriptLock)
DATA_TWO_INT_RECORD(ScriptPlay)
DATA_TWO_INT_RECORD(ScriptUnlock)
DATA_TWO_INT_RECORD(StorySetWanted)
DATA_TWO_INT_RECORD(StoryRaiseWanted)
DATA_TWO_INT_RECORD(StoryDropWanted)
DATA_TWO_INT_RECORD(StoryTimer)
DATA_TWO_INT_RECORD(StoryWait)
DATA_TWO_INT_RECORD(SystemStopMusic)

#undef DATA_TWO_INT_RECORD

#define DATA_THREE_INT_RECORD(Name)                   \
    class Name {                                      \
    public:                                           \
        void read(IStreamBase* stream);               \
                                                      \
    private:                                          \
        const void* dispatch;                         \
        int first;                                    \
        int second;                                   \
        int third;                                    \
    };                                                \
                                                      \
    void Name::read(IStreamBase* stream)              \
    {                                                 \
        ReadField(stream, first);                     \
        ReadField(stream, second);                    \
        ReadField(stream, third);                     \
    }

DATA_THREE_INT_RECORD(TutorialPop)
DATA_THREE_INT_RECORD(TutorialShow)
DATA_THREE_INT_RECORD(VarSet)
DATA_THREE_INT_RECORD(VarWait)
DATA_THREE_INT_RECORD(SystemPlayMusic)

#undef DATA_THREE_INT_RECORD

#define DATA_FOUR_INT_RECORD(Name)                    \
    class Name {                                      \
    public:                                           \
        void read(IStreamBase* stream);               \
                                                      \
    private:                                          \
        const void* dispatch;                         \
        int first;                                    \
        int second;                                   \
        int third;                                    \
        int fourth;                                   \
    };                                                \
                                                      \
    void Name::read(IStreamBase* stream)              \
    {                                                 \
        ReadField(stream, first);                     \
        ReadField(stream, second);                    \
        ReadField(stream, third);                     \
        ReadField(stream, fourth);                    \
    }

DATA_FOUR_INT_RECORD(SystemRandom)
DATA_FOUR_INT_RECORD(SystemRepeatRandom)

#undef DATA_FOUR_INT_RECORD

// Integer, flag, integer. The flag is a single byte, so it needs no swap.
#define DATA_INT_FLAG_INT_RECORD(Name)                \
    class Name {                                      \
    public:                                           \
        void read(IStreamBase* stream);               \
                                                      \
    private:                                          \
        const void* dispatch;                         \
        int first;                                    \
        bool flag;                                    \
        int second;                                   \
    };                                                \
                                                      \
    void Name::read(IStreamBase* stream)              \
    {                                                 \
        ReadField(stream, first);                     \
        ReadField(stream, flag);                      \
        ReadField(stream, second);                    \
    }

DATA_INT_FLAG_INT_RECORD(FactionStatus)
DATA_INT_FLAG_INT_RECORD(StoryWaitWantedLevel)

#undef DATA_INT_FLAG_INT_RECORD

class StoryLockWantedLevel {
public:
    void read(IStreamBase* stream);

private:
    const void* dispatch;
    int level;
    bool locked;
    int first;
    int second;
};

void StoryLockWantedLevel::read(IStreamBase* stream)
{
    ReadField(stream, level);
    ReadField(stream, locked);
    ReadField(stream, first);
    ReadField(stream, second);
}

}
