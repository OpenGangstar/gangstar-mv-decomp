// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp (Menus::ConfirmPayment::ConfirmPayment). Its MIT
// notice is retained in WCH-LICENSE.txt. Miami drops widget 21 like West
// Coast Hustle but appends widgets 30, 16 and 32 instead of 28.

namespace gameswf {
template<class T>
class array {
public:
    void append(const T* other, int count);
    void remove(int index);

    T* elements;
    int size;
    int capacity;
};
}

namespace Menus {
class Confirm {
public:
    Confirm(const char* name);
    virtual ~Confirm();

protected:
    unsigned char unknown4[92 - 4];
    gameswf::array<int> widgetIds;
};

class ConfirmPayment : public Confirm {
public:
    ConfirmPayment(const char* name);
    virtual ~ConfirmPayment();
};
}

Menus::ConfirmPayment::ConfirmPayment(const char* name)
    : Confirm(name)
{
    gameswf::array<int>* ids = &widgetIds;
    for (int i = 0; i < ids->size; ++i) {
        if (ids->elements[i] == 21) {
            ids->remove(i);
            break;
        }
    }
    const int widgets[3] = {30, 16, 32};
    ids->append(widgets, 3);
}
