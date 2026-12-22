// Adapted from WCH GS3DStuff.cpp at commit 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.
// Miami reads the profile into gPhonePerf, then applies per-device presets
// and the Box2D pair limits. Uncalled virtuals are placeholders.

extern "C" void appDebugLog(const char* tag, const char* message);
extern "C" int nativeGetDeviceType();

class Stream {
public:
    virtual ~Stream() {}
    virtual void keyFunction();
    void Close();
};

class DataStream : public Stream {
public:
    enum endian { BigEndian = 0 };
    DataStream(Stream& stream, endian order);
    virtual void dataKeyFunction();
    int ReadInt();
    bool ReadBoolean();
    void Skip(int count);

    int unknown4[3];
};

class BufferStream : public Stream {
public:
    void Close();
};

class ResStream : public BufferStream {
public:
    ResStream(const char* name, int mode);
    ~ResStream();

    char unknown4[1052];
};

struct PhonePerf {
    bool flag0;
    bool flag1;
    bool flag2;
    bool flag3;
    bool flag4;
    bool flag5;
    bool flag6;
    bool flag7;
    bool flag8;
    bool flag9;
    int value12;
    int value16;
    int value20;
    int value24;
    int value28;
    int value32;
    int value36;
    bool flag40;
    bool flag41;

    void Read(DataStream& stream)
    {
        flag0 = stream.ReadBoolean();
        flag1 = stream.ReadBoolean();
        flag2 = stream.ReadBoolean();
        flag3 = stream.ReadBoolean();
        flag4 = stream.ReadBoolean();
        flag5 = stream.ReadBoolean();
        flag6 = stream.ReadBoolean();
        flag7 = stream.ReadBoolean();
        flag8 = stream.ReadBoolean();
        flag9 = stream.ReadBoolean();
        value12 = stream.ReadInt();
        value16 = stream.ReadInt();
        value20 = stream.ReadInt();
        value24 = stream.ReadInt();
        value28 = stream.ReadInt();
        value32 = stream.ReadInt();
        value36 = stream.ReadInt();
        flag40 = stream.ReadBoolean();
        flag41 = stream.ReadBoolean();
    }
};

extern PhonePerf gPhonePerf;
extern bool gDrawWaterFar;
extern bool gTweakEnableRetroEffect;
extern bool gTweakEnableShadow;
extern bool g_useLightings;
extern int b2_maxProxies;
extern int b2_maxPairs;
extern int b2_tableCapacity;
extern int b2_tableMask;

class GS3DStuff {
public:
    static void loadPerformanceProfile(const char* name);
    static int s_perfConfig;
};

void GS3DStuff::loadPerformanceProfile(const char* name)
{
    ResStream resource(name, 1);
    DataStream stream(resource, DataStream::BigEndian);
    stream.ReadInt();
    for (int index = 0; index < s_perfConfig; ++index)
        stream.Skip(stream.ReadInt());
    stream.ReadInt();
    gPhonePerf.Read(stream);

    appDebugLog("Gameloft", "nativeGetDeviceType returned Lower Setting Profile1");
    if (nativeGetDeviceType() == 1) {
        appDebugLog("Gameloft", "nativeGetDeviceType returned:Motorola 1");
        gPhonePerf.flag0 = false;
        gPhonePerf.flag1 = false;
        gPhonePerf.flag3 = false;
        gPhonePerf.flag4 = false;
        gPhonePerf.flag5 = false;
        gPhonePerf.flag6 = false;
        gPhonePerf.flag7 = false;
        gPhonePerf.flag8 = false;
        gPhonePerf.flag9 = false;
        gPhonePerf.flag40 = true;
        gPhonePerf.value12 = 6500;
        gPhonePerf.value16 = 14000;
        gPhonePerf.value20 = 6;
        gPhonePerf.value28 = 2;
        gPhonePerf.value32 = 2;
        gPhonePerf.value36 = 2;
    } else if (nativeGetDeviceType() == 2) {
        appDebugLog("Gameloft", "nativeGetDeviceType returned:Samsung 2");
        gPhonePerf.value12 = 10000;
        gPhonePerf.value16 = 30000;
        gPhonePerf.flag0 = false;
        gPhonePerf.flag3 = false;
        gPhonePerf.flag6 = false;
        gPhonePerf.flag5 = false;
    } else if (nativeGetDeviceType() == 3) {
        appDebugLog("Gameloft", "nativeGetDeviceType returned:HTC 3");
        gPhonePerf.flag0 = false;
        gPhonePerf.flag1 = false;
        gPhonePerf.flag2 = false;
        gPhonePerf.flag3 = false;
        gPhonePerf.flag4 = false;
        gPhonePerf.flag5 = false;
        gPhonePerf.flag6 = false;
        gPhonePerf.flag7 = false;
        gPhonePerf.flag8 = false;
        gPhonePerf.flag9 = false;
        gPhonePerf.value12 = 6000;
        gPhonePerf.value16 = 15000;
        gPhonePerf.value28 = 1;
        gPhonePerf.value32 = 1;
        gPhonePerf.value36 = 2;
        gPhonePerf.flag40 = true;
        gDrawWaterFar = false;
        gTweakEnableRetroEffect = false;
        gTweakEnableShadow = false;
        g_useLightings = false;
    } else if (nativeGetDeviceType() == 4) {
        appDebugLog("Gameloft", "nativeGetDeviceType returned:Motorola Low End 4");
        gPhonePerf.flag0 = false;
        gPhonePerf.value12 = 6000;
        gPhonePerf.flag1 = false;
        gPhonePerf.flag2 = false;
        gPhonePerf.value16 = 13000;
        gPhonePerf.value20 = 6;
        gPhonePerf.flag3 = false;
        gPhonePerf.flag4 = false;
        gPhonePerf.flag5 = false;
        gPhonePerf.flag6 = false;
        gPhonePerf.flag7 = false;
        gPhonePerf.flag8 = false;
        gPhonePerf.flag9 = false;
        gPhonePerf.value28 = 1;
        gPhonePerf.value32 = 1;
        gPhonePerf.value36 = 1;
        gPhonePerf.flag40 = true;
        gDrawWaterFar = false;
        gTweakEnableRetroEffect = false;
        gTweakEnableShadow = false;
        g_useLightings = false;
    }

    stream.Stream::Close();
    resource.BufferStream::Close();
    b2_maxProxies = 16384;
    b2_maxPairs = 131072;
    b2_tableCapacity = 131072;
    b2_tableMask = 131071;
}
