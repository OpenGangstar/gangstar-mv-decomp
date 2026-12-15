// Reconstructed from Miami retail assembly.
// Constant capability answers of the glf-backed stream and file system.

class IFileStreamGlf {
public:
    bool canWrite() const;
};

class FileSystemGlf {
public:
    bool isFileNewerThan(const char* file, const char* reference) const;
};

bool IFileStreamGlf::canWrite() const
{
    return false;
}

bool FileSystemGlf::isFileNewerThan(const char*, const char*) const
{
    return true;
}
