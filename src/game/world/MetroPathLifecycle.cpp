// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: MetroManager::MetroPath is 64 bytes: four words,
// a GameAllocator string (+16), a GameAllocator int vector (+40) and three
// words (+52..+60). MetroManager starts with a vector of paths.

void CustomFree(void* pointer, int hint);

template<class T> class GameAllocator {};

namespace std {
template<class T> struct char_traits {};

template<class C, class Tr, class A> class basic_string {
public:
    basic_string(const basic_string& other)
    {
        endOfStorage = buffer.staticBuffer + 16;
        finish = buffer.staticBuffer;
        _M_range_initialize(other.begin(), other.finish);
    }

    ~basic_string()
    {
        if (endOfStorage != buffer.staticBuffer + 16 && buffer.start != 0)
            CustomFree(buffer.start, 0);
    }

    const C* begin() const
    {
        return endOfStorage == buffer.staticBuffer + 16 ? buffer.staticBuffer : buffer.start;
    }

    void _M_range_initialize(const C* first, const C* last);

    union {
        C* start;
        C staticBuffer[16];
    } buffer;         // +0
    C* finish;        // +16
    C* endOfStorage;  // +20
};

template<class T, class A> class vector {
public:
    vector(const vector& other);
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int n) { return start[n]; }

    T* start;
    T* finish;
    T* endOfStorage;
};
} // namespace std

class MetroManager {
public:
    class MetroPath {
    public:
        MetroPath(const MetroPath& other);
        ~MetroPath();
        void updatePostPhysics();

    private:
        int unknown0;
        int unknown4;
        int unknown8;
        int unknown12;
        std::basic_string<char, std::char_traits<char>, GameAllocator<char> > name; // +16
        std::vector<int, GameAllocator<int> > nodes; // +40
        int unknown52;
        int unknown56;
        int unknown60;
    };

    void updatePostPhysics();

private:
    std::vector<MetroPath, GameAllocator<MetroPath> > paths; // +0
};

MetroManager::MetroPath::MetroPath(const MetroPath& other)
    : unknown0(other.unknown0), unknown4(other.unknown4), unknown8(other.unknown8),
      unknown12(other.unknown12), name(other.name), nodes(other.nodes),
      unknown52(other.unknown52), unknown56(other.unknown56), unknown60(other.unknown60)
{
}

MetroManager::MetroPath::~MetroPath() {}

void MetroManager::updatePostPhysics()
{
    for (unsigned int i = 0; i < paths.size(); ++i)
        paths[i].updatePostPhysics();
}
