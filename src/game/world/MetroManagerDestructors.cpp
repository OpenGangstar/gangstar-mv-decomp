// Reconstructed from Miami retail assembly.
// Releases every path's metro, clears the singleton, then destroys the
// 64-byte path records (the vector destructor is emitted elsewhere).

template <class T> class GameAllocator {};

namespace std {
template <class T, class A> class vector {
public:
    ~vector();
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int i) { return start[i]; }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
} // namespace std

class Metro {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void release();
};

class MetroManager {
public:
    struct MetroPath {
        Metro* metro;
        char unknown4[60];
    };

    ~MetroManager();

    static MetroManager* m_instance;

private:
    std::vector<MetroPath, GameAllocator<MetroPath> > paths;
};

MetroManager::~MetroManager()
{
    for (int i = 0; i < paths.size(); ++i) {
        MetroPath& path = paths[i];
        if (path.metro)
            path.metro->release();
        path.metro = 0;
    }
    m_instance = 0;
}
