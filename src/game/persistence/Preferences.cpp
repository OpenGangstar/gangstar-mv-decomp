// Preferences::SampleAndSave adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/Preferences.cpp.
// See src/game/world/WCH-LICENSE.txt. The rest is reconstructed from
// Miami retail assembly.
//
// Translation unit Game/Persistence/Preferences.cpp (Preferences.cpp#4754),
// in retail address order. Preferences derives from Persistence, whose
// constructor and destructor are out of line. Preferences::Load is not
// defined here, so this file does not emit _ZTV11Preferences.
// The FileStream objects and the playlist name buffer are char arrays, so
// -fstack-protector (retail's flag for this file) guards those frames.
// GetDefaultFilename's buffer is a function-local static in plain .data
// (-fno-data-sections). FileStream is 0x574 bytes with its open flag at +4;
// the Block shapes are those in PersistenceBlocks.cpp. Undefined Read
// overrides keep the Stream, DataStream and Block vtables out of this
// object. LoadAndApply is not matched yet. Field names are placeholders.

extern "C" char* strcpy(char* destination, const char* source);
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

class Stream {
public:
    virtual ~Stream() {}
    virtual int Read(void* buffer, int size);   // keeps the vtable external
};

struct NativeFileStorage {
    unsigned int streamState[0x20 / 4];
    char path[0x400];
    unsigned int pathFlags;
    unsigned int implementationState[(0x564 - 0x424) / 4];
    void* implementation;
};

class FileStream : public Stream {
public:
    FileStream(const char* name, int flags);
    virtual ~FileStream();
    bool IsOpen() const { return isOpen; }
    bool IsValid() const;
    int Size();
    void Close();

private:
    bool isOpen;   // +4
    unsigned char streamPadding[3];
    NativeFileStorage file;
    void* alternateFile;
};

typedef char FileStreamSize[sizeof(FileStream) == 0x574 ? 1 : -1];

class DataStream : public Stream {
public:
    enum endian { NATIVE_ENDIAN = 0 };
    DataStream(Stream& stream, endian order);
    virtual int Read(void* buffer, int size);   // keeps the vtable external

private:
    Stream* stream;   // +4
    int order;        // +8
    int position;     // +12
};

class Persistence {
public:
    struct Block {
        Block() {}
        virtual ~Block() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int id;          // +4
        int payloadSize; // +8
    };

    struct BlockInt : public Block {
        BlockInt() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        int value; // +12
    };

    struct BlockString : public Block {
        BlockString();
        ~BlockString();
        virtual void Write(DataStream* stream) const;
        int length; // +12
        char* text; // +16
    };

    Persistence();
    virtual void Load();
    virtual ~Persistence();

    void SetDataStream(DataStream* stream);
    bool ReadBlock(Block& block);
    bool WriteBlock(const Block& block);

private:
    int unknown04;
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    unsigned char unknown0[0x1c];
    int steeringMode;   // +0x1c
    int throttleMode;   // +0x20
};

struct SStringManagerView {
    int unknown0;
    int language;   // +4
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179e0];
    SStringManagerView* stringManager;   // +0x179e0
};

class StoryManager {
public:
    static StoryManager* getInstance();
    unsigned int flags;   // bit 0 is saved
};

class SoundManager {
public:
    static SoundManager* getInstance();
    float getSfxVolume() const;
    float getVfxVolume() const;
    float getMusicVolume() const;
    void getPlaylistName(int playlist, char* name) const;
};

namespace Widgets {
class Volumes {
public:
    static int s_playlist;
};
}

namespace Menus {
class OptionGameSettings {
public:
    static int GetOrientation();
};
}

class Preferences : public Persistence {
public:
    Preferences();
    virtual void Load();
    virtual ~Preferences();

    static char* GetDefaultFilename();
    bool Exist(const char* name);
    int GetOrientation(const char* name);
    bool LoadAndApply(const char* name);
    bool SampleAndSave(const char* name);
};

// A writable 1024-byte buffer that starts as "Gangstar2.preferences".
char* Preferences::GetDefaultFilename()
{
    static char preferenceFile[1024] = "Gangstar2.preferences";
    return preferenceFile;
}

// Whether a file of the given name opens for reading (FileStream flags
// 129); this is unused.
bool Preferences::Exist(const char* name)
{
    FileStream file(name, 129);
    return file.IsOpen();
}

// Reads up to ten blocks of the named preferences file, looking for the
// integer block with id 8 (the saved orientation). Returns -1 when the
// file is missing, empty or has no such block.
int Preferences::GetOrientation(const char* name)
{
    FileStream file(name, 129);
    if (!file.IsValid())
        return -1;
    DataStream stream(file, DataStream::NATIVE_ENDIAN);
    SetDataStream(&stream);
    if (file.Size() > 0) {
        BlockInt block;
        for (int i = 0; i < 10; ++i) {
            ReadBlock(block);
            if (block.id == 8)
                return block.value;
        }
    }
    return -1;
}

// Writes the current preferences to the named file (FileStream flags 178)
// as Persistence blocks:
// - a version block (id -1, 0x03010630);
// - the HUD steering and throttle modes (ids 0 and 1). Throttle mode
//   0x300008 is saved as 0xc004;
// - the string manager's language (id 2);
// - the story manager's first flag bit (id 3);
// - the sfx, vfx and music volumes as percentages (ids 4 to 6);
// - the current playlist name as a string block (id 7);
// - the menu orientation (id 8).
// Returns false when the file does not open.
bool Preferences::SampleAndSave(const char* name)
{
    FileStream file(name, 178);
    if (!file.IsValid())
        return false;
    DataStream data(file, DataStream::NATIVE_ENDIAN);
    SetDataStream(&data);
    BlockInt block;
    CHudManager* hud = CHudManager::s_hudManager;
    block.id = -1;
    block.value = 0x03010630;
    WriteBlock(block);
    block.id = 0;
    block.value = hud->steeringMode;
    WriteBlock(block);
    block.id = 1;
    block.value = hud->throttleMode == 0x300008 ? 0xc004 : hud->throttleMode;
    WriteBlock(block);
    block.id = 2;
    block.value = Application::GetInstance()->stringManager->language;
    WriteBlock(block);
    block.id = 3;
    block.value = StoryManager::getInstance()->flags & 1;
    WriteBlock(block);
    block.id = 4;
    block.value = static_cast<int>(SoundManager::getInstance()->getSfxVolume() * 100.0f);
    WriteBlock(block);
    block.id = 5;
    block.value = static_cast<int>(SoundManager::getInstance()->getVfxVolume() * 100.0f);
    WriteBlock(block);
    block.id = 6;
    block.value = static_cast<int>(SoundManager::getInstance()->getMusicVolume() * 100.0f);
    WriteBlock(block);
    {
        BlockString playlist;
        playlist.id = 7;
        char playlistName[128];
        SoundManager::getInstance()->getPlaylistName(Widgets::Volumes::s_playlist, playlistName);
        playlist.length = 128;
        playlist.text = static_cast<char*>(CustomAlloc(
            128, "..\\..\\..\\project_vs2008/..\\sources\\Game\\Persistence\\Preferences.cpp", 88, 2));
        strcpy(playlist.text, playlistName);
        WriteBlock(playlist);
    }
    block.id = 8;
    block.value = Menus::OptionGameSettings::GetOrientation();
    WriteBlock(block);
    SetDataStream(0);
    file.Close();
    return true;
}

Preferences::~Preferences()
{
}

Preferences::Preferences()
{
}
