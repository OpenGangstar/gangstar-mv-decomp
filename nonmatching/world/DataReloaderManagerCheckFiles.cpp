// Reconstructed from Miami retail assembly.
// Marks every monitored entry whose file changed. If any did, rebuilds the
// data and hands each changed file to its reloader, logging failures.
// Uncalled virtuals are placeholders.

void ExecCommand(const char* command);

class Logs {
public:
    static void error(const char* text);
};

class IStreamBase;

class FileSystemBase {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void close(IStreamBase*& stream); // +20
    virtual void slot6();
    virtual IStreamBase* open(const char* path); // +28
    virtual void slot8();
    virtual bool hasChanged(const char* directory, const char* path); // +36

    static FileSystemBase* s_fileSystemBase;
};

class ReloadString {
public:
    const char* c_str() const
    {
        return storageEnd == (const char*)&finish ? data.buffer : data.start;
    }

private:
    union {
        char* start;
        char buffer[16];
    } data;
    char* finish;
    char* storageEnd;
};

class DataReloader {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void reload(IStreamBase* stream, const char* path); // +8
};

struct ReloadEntry {
    DataReloader* reloader;
    ReloadString directory; // +4
    ReloadString path;      // +28
    bool changed;           // +52
};

class DataReloaderManager {
public:
    virtual ~DataReloaderManager();
    void checkFiles() const;
    void _trace(const char* text) const;

private:
    ReloadEntry** start;  // +4
    ReloadEntry** finish; // +8
};

void DataReloaderManager::checkFiles() const
{
    bool anyChanged = false;
    for (ReloadEntry** it = start; it != finish; ++it) {
        ReloadEntry* entry = *it;
        if (FileSystemBase::s_fileSystemBase->hasChanged(entry->directory.c_str(),
                                                         entry->path.c_str())) {
            entry->changed = true;
            anyChanged = true;
        }
    }
    if (!anyChanged)
        return;
    ExecCommand("cmd.exe /C \"%CD%/../../../make/sconsmakedata\" platform=PC pvrtc=False lite=False");
    for (ReloadEntry** it = start; it != finish; ++it) {
        ReloadEntry* entry = *it;
        if (!entry->changed)
            continue;
        IStreamBase* stream = FileSystemBase::s_fileSystemBase->open(entry->path.c_str());
        if (!stream) {
            Logs::error("Can't open file for reloading the data:");
            Logs::error(entry->path.c_str());
            continue;
        }
        entry->reloader->reload(stream, entry->path.c_str());
        FileSystemBase::s_fileSystemBase->close(stream);
        entry->changed = false;
        _trace("File reloaded:");
        _trace(entry->path.c_str());
    }
}
