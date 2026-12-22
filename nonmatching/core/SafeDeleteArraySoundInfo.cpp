// Reconstructed from Miami retail assembly: the SafeDeleteArray helper
// template, instantiated for SoundManager::SoundInfo (56 bytes, DataHandle
// at +16).

namespace vox {
class DataHandle {
public:
    virtual ~DataHandle();

private:
    unsigned char unobserved4[36];
};
}  // namespace vox

class SoundManager {
public:
    struct SoundInfo {
        ~SoundInfo() {}

        unsigned char unobserved0[16];
        vox::DataHandle handle;  // +16
    };
};

template <class T>
void SafeDeleteArray(T*& array)
{
    delete[] array;
    array = 0;
}

template void SafeDeleteArray<SoundManager::SoundInfo>(SoundManager::SoundInfo*& array);
