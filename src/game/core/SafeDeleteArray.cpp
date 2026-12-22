// Reconstructed from Miami retail assembly: the SafeDeleteArray helper
// template, instantiated for vox::DataHandle (40 bytes, virtual destructor).
// The unit is built with -fno-ivopts: the retail destructor loop keeps the
// unfolded element pointer.

namespace vox {
class DataHandle {
public:
    virtual ~DataHandle();

private:
    unsigned char unobserved4[36];
};
}  // namespace vox

template <class T>
void SafeDeleteArray(T*& array)
{
    delete[] array;
    array = 0;
}

template void SafeDeleteArray<vox::DataHandle>(vox::DataHandle*& array);
