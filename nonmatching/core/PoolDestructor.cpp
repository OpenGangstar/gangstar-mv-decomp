// Reconstructed from Miami retail assembly. A Pool owns a scratch buffer (+0)
// and a GameAllocator vector of Node* (+24..+32) that it deletes on
// destruction. The STLport vector is reduced to the inline pieces used here.

void CustomFree(void* block, int flags);

class Node {
public:
    ~Node();
};

template <class T>
class GameVector {
public:
    typedef T* iterator;

    ~GameVector()
    {
        if (start)
            CustomFree(start, 0);
    }
    iterator begin() { return start; }
    iterator end() { return finish; }
    void clear()
    {
        if (finish != start)
            finish = start;
    }

private:
    T* start;           // +0
    T* finish;          // +4
    T* endOfStorage;    // +8
};

class Pool {
public:
    ~Pool();

private:
    char* buffer;  // +0
    unsigned char unobserved4[20];
    GameVector<Node*> nodes;  // +24
};

Pool::~Pool()
{
    delete[] buffer;
    buffer = 0;
    for (GameVector<Node*>::iterator it = nodes.begin(); nodes.end() != it; ++it) {
        delete *it;
    }
    nodes.clear();
}
