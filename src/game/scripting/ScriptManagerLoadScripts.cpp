// Miami ScriptManager::loadScripts reconstruction (retail assembly).
// Field helpers follow legacy-a's ScriptDataRead.cpp.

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

class FileSystemBase {
public:
    static FileSystemBase* s_fileSystemBase;

    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void close(IStreamBase*& stream);           // +20
    virtual void unknownSlot6();
    virtual IStreamBase* open(const char* filename);    // +28
};

class Script {
public:
    enum eType {
        Normal = 0,
        AI = 1,
        ET_FORCE_32BIT = 0x7fffffff
    };
};

static const char allScriptsFile[] = "./allscripts_pyarray.bin";
static const char aiScriptsFile[] = "./AIScripts_pyarray.bin";
static const char unlockedScriptsFile[] = "./UnlockedScripts_pyarray.bin";
static const char scriptManagerFile[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\ScriptManager.cpp";

class ScriptManager {
public:
    void loadScripts();
    void loadScriptFile(const char* filename, Script::eType type);

private:
    unsigned char unknown000[0x300];
    int unlockedCount;                      // +0x300
    int* unlockedIDs;                       // +0x304
};

void ScriptManager::loadScripts()
{
    loadScriptFile(allScriptsFile, Script::Normal);
    loadScriptFile(aiScriptsFile, Script::AI);

    IStreamBase* stream = FileSystemBase::s_fileSystemBase->open(unlockedScriptsFile);
    ReadField(stream, unlockedCount);
    if (unlockedCount) {
        unlockedIDs = (int*)CustomAlloc(unlockedCount * sizeof(int), scriptManagerFile, 522, 2);
        for (int i = 0; i < unlockedCount; ++i) {
            StreamReader::readAs(stream, &unlockedIDs[i]);
            FromLittleEndian(unlockedIDs[i]);
        }
    }
    FileSystemBase::s_fileSystemBase->close(stream);
}
