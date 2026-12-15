// Reconstructed from Miami retail assembly.
// Data::*::finalize releases each owned array (count, data pointer pair):
// when present, delete[] data, then clear the pointer and the count. Offsets are observed
// per record in Miami; the element types are not established.
template <class T>
struct ScriptArray {
    int count;
    T* data;

    void release()
    {
        if (data) {
            delete[] data;
            data = 0;
            count = 0;
        }
    }
};

namespace Data {

struct ActorWalk {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ActorWalk::finalize()
{
    array12.release();
}

struct ActorStop {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorStop::finalize()
{
    array8.release();
}

struct ActorMove {
    void finalize();

    unsigned char unknown0[16];
    ScriptArray<int> array16; // +16
};

void ActorMove::finalize()
{
    array16.release();
}

struct ActorFaceTarget {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ActorFaceTarget::finalize()
{
    array12.release();
}

struct ActorSearchForWanted {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorSearchForWanted::finalize()
{
    array8.release();
}

struct ActorGuard {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorGuard::finalize()
{
    array8.release();
}

struct ActorWaitGetIn {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
};

void ActorWaitGetIn::finalize()
{
    array8.release();
    array16.release();
}

struct ActorWaitGetOut {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorWaitGetOut::finalize()
{
    array8.release();
}

struct ActorWaitStop {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorWaitStop::finalize()
{
    array8.release();
}

struct ActorTakeCover {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorTakeCover::finalize()
{
    array8.release();
}
}
