// Reconstructed from Miami retail assembly.
// Script command records with an integer field and a length-prefixed
// string: read the integer and the length (each converted from
// little-endian in place), replace the string buffer with a CustomAlloc
// block tagged with the generated reader header and line, then read the
// characters and terminate them.
// Field helpers follow legacy-a's ScriptDataRead.cpp. Retail binds read() weak
// (an inline header member), so it is declared weak here.

class IStreamBase;

class StreamReader {
public:
    template<class T> static void readAs(IStreamBase* stream, T* value);
    static void readStringEx(IStreamBase* stream, char* buffer, unsigned long long length);
};

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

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

#define PYSTRUCT_READ_FILE "..\\..\\..\\project_vs2008/..\\data\\build_data\\pydata/strct/ScriptCommands_pystruct_read.h"

inline void ReadString(IStreamBase* stream, unsigned int& length, char*& text, int line)
{
    ReadField(stream, length);
    if (text)
        delete[] text;
    text = (char*)CustomAlloc(length + 1, PYSTRUCT_READ_FILE, line, 2);
    StreamReader::readStringEx(stream, text, length);
    text[length] = 0;
}

namespace Data {

#define DATA_INT_STRING_RECORD(Name, line)                    \
    class Name {                                              \
    public:                                                   \
        void read(IStreamBase* stream) __attribute__((weak)); \
                                                              \
    private:                                                  \
        const void* dispatch;                                 \
        int value0;                                           \
        unsigned int length;                                  \
        char* text;                                           \
    };                                                        \
                                                              \
    void Name::read(IStreamBase* stream)                      \
    {                                                         \
        ReadField(stream, value0);                            \
        ReadString(stream, length, text, line);               \
    }

DATA_INT_STRING_RECORD(RaceStart, 2271)
DATA_INT_STRING_RECORD(ActorGoTo, 547)
DATA_INT_STRING_RECORD(ActorStartHurdle, 1123)
DATA_INT_STRING_RECORD(ActorUpdateHurdle, 1284)
DATA_INT_STRING_RECORD(ActorStartClimb, 1106)
DATA_INT_STRING_RECORD(ActorExitClimb, 392)
DATA_INT_STRING_RECORD(ActorDrive, 279)
DATA_INT_STRING_RECORD(ActorSail, 858)
DATA_INT_STRING_RECORD(ActorSteerTowardDeepWater, 1165)
DATA_INT_STRING_RECORD(ActorAllowCatchup, 45)
DATA_INT_STRING_RECORD(ActorApproachIntersection, 62)
DATA_INT_STRING_RECORD(ActorCorrectCrash, 203)
DATA_INT_STRING_RECORD(ActorStopForObject, 1199)
DATA_INT_STRING_RECORD(ActorPitManeuver, 725)
DATA_INT_STRING_RECORD(ActorCutoffManeuver, 220)
DATA_INT_STRING_RECORD(ActorBumpManeuver, 127)
DATA_INT_STRING_RECORD(ActorCopStop, 186)
DATA_INT_STRING_RECORD(ActorFollowPath, 457)
DATA_INT_STRING_RECORD(ActorFollowTarget, 474)
DATA_INT_STRING_RECORD(ActorShutdown, 1026)
DATA_INT_STRING_RECORD(ActorArrestTarget, 79)
DATA_INT_STRING_RECORD(ActorKnockOut, 581)
DATA_INT_STRING_RECORD(ActorDown, 262)
DATA_INT_STRING_RECORD(ActorStunned, 1233)
DATA_INT_STRING_RECORD(ActorSetTargetDestination, 967)
DATA_INT_STRING_RECORD(ActorRaiseWeapon, 742)
DATA_INT_STRING_RECORD(ActorLowerWeapon, 615)
DATA_INT_STRING_RECORD(ActorMeleeHit, 666)
DATA_INT_STRING_RECORD(ActorMeleeKick, 683)
DATA_INT_STRING_RECORD(ActorMeleeFlinch, 649)
DATA_INT_STRING_RECORD(ActorMeleeAttack, 632)
DATA_INT_STRING_RECORD(ActorShoot, 1009)
DATA_INT_STRING_RECORD(ActorStopShooting, 1216)
DATA_INT_STRING_RECORD(ActorStartBurst, 1089)
DATA_INT_STRING_RECORD(ActorReload, 759)
DATA_INT_STRING_RECORD(ActorReloadWeapon, 776)
DATA_INT_STRING_RECORD(ActorEquipWeapon, 375)
DATA_INT_STRING_RECORD(ActorEquipMeleeWeapon, 358)
DATA_INT_STRING_RECORD(ActorUnequipWeapon, 1267)
DATA_INT_STRING_RECORD(ActorAcquireTarget, 28)
DATA_INT_STRING_RECORD(ActorReposition, 793)
DATA_INT_STRING_RECORD(ActorCombat, 169)
DATA_INT_STRING_RECORD(ActorStop, 1182)
DATA_INT_STRING_RECORD(ActorSearchForWanted, 875)
DATA_INT_STRING_RECORD(ActorGuard, 564)
DATA_INT_STRING_RECORD(ActorWaitGetOut, 1448)
DATA_INT_STRING_RECORD(ActorWaitStop, 1465)
DATA_INT_STRING_RECORD(ActorTakeCover, 1250)
DATA_INT_STRING_RECORD(ActorLeaveCover, 598)
DATA_INT_STRING_RECORD(VehicleDestroy, 2984)
DATA_INT_STRING_RECORD(VehicleStopChase, 3101)
DATA_INT_STRING_RECORD(CineExplosion, 1583)
DATA_INT_STRING_RECORD(ObjectDisable, 1829)
DATA_INT_STRING_RECORD(ObjectRelease, 1980)
DATA_INT_STRING_RECORD(ObjectStop, 2108)
DATA_INT_STRING_RECORD(ObjectSetRandomDestination, 2091)
DATA_INT_STRING_RECORD(ObjectSetNearestWaterEdgeDestination, 2018)
DATA_INT_STRING_RECORD(ObjectEnableCollisions, 1894)
DATA_INT_STRING_RECORD(ObjectDisableCollisions, 1846)
DATA_INT_STRING_RECORD(PlayerSwitch, 2185)
DATA_INT_STRING_RECORD(PlayerWaitForTargetInSniperSight, 2202)
DATA_INT_STRING_RECORD(StoryWaitPhoto, 2659)
DATA_INT_STRING_RECORD(StoryWaitStolen, 2676)
DATA_INT_STRING_RECORD(SystemDebug, 2708)

#undef DATA_INT_STRING_RECORD

#define DATA_INT_BOOL_BOOL_STRING_RECORD(Name, line)          \
    class Name {                                              \
    public:                                                   \
        void read(IStreamBase* stream) __attribute__((weak)); \
                                                              \
    private:                                                  \
        const void* dispatch;                                 \
        int value0;                                           \
        bool flag1;                                           \
        bool flag2;                                           \
        unsigned int length;                                  \
        char* text;                                           \
    };                                                        \
                                                              \
    void Name::read(IStreamBase* stream)                      \
    {                                                         \
        ReadField(stream, value0);                            \
        ReadField(stream, flag1);                             \
        ReadField(stream, flag2);                             \
        ReadString(stream, length, text, line);               \
    }

DATA_INT_BOOL_BOOL_STRING_RECORD(ActorDie, 245)
DATA_INT_BOOL_BOOL_STRING_RECORD(ActorCanFight, 152)

#undef DATA_INT_BOOL_BOOL_STRING_RECORD

#define DATA_INT_BOOL_STRING_RECORD(Name, line)               \
    class Name {                                              \
    public:                                                   \
        void read(IStreamBase* stream) __attribute__((weak)); \
                                                              \
    private:                                                  \
        const void* dispatch;                                 \
        int value0;                                           \
        bool flag1;                                           \
        unsigned int length;                                  \
        char* text;                                           \
    };                                                        \
                                                              \
    void Name::read(IStreamBase* stream)                      \
    {                                                         \
        ReadField(stream, value0);                            \
        ReadField(stream, flag1);                             \
        ReadString(stream, length, text, line);               \
    }

DATA_INT_BOOL_STRING_RECORD(ActorGetOut, 530)
DATA_INT_BOOL_STRING_RECORD(ActorDriveRecklessly, 307)
DATA_INT_BOOL_STRING_RECORD(ActorRun, 814)
DATA_INT_BOOL_STRING_RECORD(ActorWalk, 1486)
DATA_INT_BOOL_STRING_RECORD(ActorFaceTarget, 413)
DATA_INT_BOOL_STRING_RECORD(ActorSneakFrom, 1047)
DATA_INT_BOOL_STRING_RECORD(VehicleSetLock, 3036)
DATA_INT_BOOL_STRING_RECORD(SystemPreventSpawnInFrontOfVehicle, 2755)

#undef DATA_INT_BOOL_STRING_RECORD

#define DATA_INT_INT_STRING_RECORD(Name, line)                \
    class Name {                                              \
    public:                                                   \
        void read(IStreamBase* stream) __attribute__((weak)); \
                                                              \
    private:                                                  \
        const void* dispatch;                                 \
        int value0;                                           \
        int value1;                                           \
        unsigned int length;                                  \
        char* text;                                           \
    };                                                        \
                                                              \
    void Name::read(IStreamBase* stream)                      \
    {                                                         \
        ReadField(stream, value0);                            \
        ReadField(stream, value1);                            \
        ReadString(stream, length, text, line);               \
    }

DATA_INT_INT_STRING_RECORD(ActorSetMood, 950)
DATA_INT_INT_STRING_RECORD(VehicleSetSpeed, 3057)
DATA_INT_INT_STRING_RECORD(ItemPlace, 1729)
DATA_INT_INT_STRING_RECORD(ObjectSetBehavior, 2001)
DATA_INT_INT_STRING_RECORD(ObjectToProtect, 2154)
DATA_INT_INT_STRING_RECORD(ObjectPlaySFX, 1942)
DATA_INT_INT_STRING_RECORD(ObjectPlayVFX, 1963)
DATA_INT_INT_STRING_RECORD(PropAttach, 2223)

#undef DATA_INT_INT_STRING_RECORD

#define DATA_INT_BOOL_INT_STRING_RECORD(Name, line)           \
    class Name {                                              \
    public:                                                   \
        void read(IStreamBase* stream) __attribute__((weak)); \
                                                              \
    private:                                                  \
        const void* dispatch;                                 \
        int value0;                                           \
        bool flag1;                                           \
        int value2;                                           \
        unsigned int length;                                  \
        char* text;                                           \
    };                                                        \
                                                              \
    void Name::read(IStreamBase* stream)                      \
    {                                                         \
        ReadField(stream, value0);                            \
        ReadField(stream, flag1);                             \
        ReadField(stream, value2);                            \
        ReadString(stream, length, text, line);               \
    }

DATA_INT_BOOL_INT_STRING_RECORD(ObjectToEscape, 2133)

#undef DATA_INT_BOOL_INT_STRING_RECORD

#define DATA_INT_STRING_INT_RECORD(Name, line)                \
    class Name {                                              \
    public:                                                   \
        void read(IStreamBase* stream) __attribute__((weak)); \
                                                              \
    private:                                                  \
        const void* dispatch;                                 \
        int value0;                                           \
        unsigned int length;                                  \
        char* text;                                           \
        int value2;                                           \
    };                                                        \
                                                              \
    void Name::read(IStreamBase* stream)                      \
    {                                                         \
        ReadField(stream, value0);                            \
        ReadString(stream, length, text, line);               \
        ReadField(stream, value2);                            \
    }

DATA_INT_STRING_INT_RECORD(StoryWaitCheckpoint, 2535)

#undef DATA_INT_STRING_INT_RECORD

}
