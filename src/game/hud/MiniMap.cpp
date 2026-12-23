// MiniMap.cpp: one source for the retail translation unit MiniMap.cpp (STT_FILE #3493,
// retail path sources/Game/HUD/Elements/MiniMap.cpp), verified in per-TU mode
// (miami_tu_v1). Reconstructed from Miami retail assembly.
//
// Defined here: TargetMarker::getInstance, folded in from the ui-1 pool worker
// (TargetMarkerGetInstance.cpp). It is a header inline that retail keeps as a WEAK copy
// in this TU; its callers here are not matched yet, so it is marked used and listed in
// kept_weak. The tracking-list members and the destructors follow; the STLport list
// shapes are those of EventManager.cpp.
//
// Not matched yet: update, the constructors, _calculateXYOffset and draw2d (see
// nonmatching/hud). Class views are partial: offsets are those of the retail accesses.

void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* filename, int line, int category);
void CustomFree(void* pointer, int category);

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
} // namespace core

// Header static of every TU that includes the engine's particle headers. Its constructor
// makes up the static initializer.
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
} // namespace ps
} // namespace glitch

inline void* operator new(unsigned int, void* place) { return place; }
inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

// ---------------------------------------------------------------------------
// STLport view

namespace stlp_priv {

struct _List_node_base {
    _List_node_base* _M_next;
    _List_node_base* _M_prev;
};

template<class T> struct _List_node : _List_node_base {
    T _M_data;
};

} // namespace stlp_priv

template<class T> class GameAllocator {
public:
    T* allocate(unsigned int count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T* pointer, unsigned int) { CustomFree(pointer, 0); }
};

namespace std {

template<class T> struct _Nonconst_traits;
template<class T> struct _Const_traits {
    typedef const T& reference;
    typedef _Const_traits<T> _ConstTraits;
    typedef _Nonconst_traits<T> _NonConstTraits;
};
template<class T> struct _Nonconst_traits {
    typedef T& reference;
    typedef _Const_traits<T> _ConstTraits;
    typedef _Nonconst_traits<T> _NonConstTraits;
};

struct _List_iterator_base {
    stlp_priv::_List_node_base* _M_node;

    _List_iterator_base(stlp_priv::_List_node_base* node) : _M_node(node) {}
    void _M_incr() { _M_node = _M_node->_M_next; }
};

template<class T, class Traits> struct _List_iterator : _List_iterator_base {
    typedef _List_iterator<T, typename Traits::_NonConstTraits> iterator;
    typedef _List_iterator<T, typename Traits::_ConstTraits> const_iterator;

    explicit _List_iterator(stlp_priv::_List_node_base* node) : _List_iterator_base(node) {}
    // Copy constructor of iterator, conversion from iterator for const_iterator.
    _List_iterator(const iterator& other) : _List_iterator_base(other._M_node) {}

    typename Traits::reference operator*() const
    {
        return static_cast<stlp_priv::_List_node<T>*>(_M_node)->_M_data;
    }
    _List_iterator& operator++()
    {
        _M_incr();
        return *this;
    }
    bool operator==(const_iterator other) const { return _M_node == other._M_node; }
    bool operator!=(const_iterator other) const { return _M_node != other._M_node; }
};

template<class T, class Alloc> class list {
    typedef stlp_priv::_List_node_base NodeBase;
    typedef stlp_priv::_List_node<T> Node;

public:
    typedef _List_iterator<T, _Nonconst_traits<T> > iterator;
    typedef _List_iterator<T, _Const_traits<T> > const_iterator;

    list() { _M_node._M_prev = _M_node._M_next = &_M_node; }
    ~list() { clear(); }

    iterator begin() { return iterator(_M_node._M_next); }
    iterator end() { return iterator(&_M_node); }
    const_iterator begin() const { return const_iterator(_M_node._M_next); }
    const_iterator end() const { return const_iterator(const_cast<NodeBase*>(&_M_node)); }

    iterator insert(iterator position, const T& value)
    {
        Node* node = static_cast<Node*>(CustomAlloc(sizeof(Node)));
        new (&node->_M_data) T(value);
        NodeBase* next = position._M_node;
        NodeBase* previous = next->_M_prev;
        node->_M_next = next;
        node->_M_prev = previous;
        previous->_M_next = node;
        next->_M_prev = node;
        return iterator(node);
    }
    void push_back(const T& value) { insert(end(), value); }

    iterator erase(iterator position)
    {
        NodeBase* next = position._M_node->_M_next;
        NodeBase* previous = position._M_node->_M_prev;
        Node* node = static_cast<Node*>(position._M_node);
        previous->_M_next = next;
        next->_M_prev = previous;
        GameAllocator<Node>().deallocate(node, 1);
        return iterator(next);
    }

    void clear()
    {
        Node* current = static_cast<Node*>(_M_node._M_next);
        while (current != &_M_node) {
            Node* node = current;
            current = static_cast<Node*>(current->_M_next);
            GameAllocator<Node>().deallocate(node, 1);
        }
        _M_node._M_next = &_M_node;
        _M_node._M_prev = &_M_node;
    }

private:
    NodeBase _M_node;
};

} // namespace std

// ---------------------------------------------------------------------------

namespace glitch {
namespace scene {
class ISceneNode;
}
}

class ASprite;

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void SetAnim(int animation);

    unsigned char unknown0[40];
    ASprite* sprite;  // +40
};

class LevelObject {
public:
    int getMapIcon() const;

    unsigned char unknown0[16];
    glitch::scene::ISceneNode* sceneNode;  // +16
    unsigned char unknown20[16];
    unsigned char typeId;                  // +36
    unsigned char unknown37[43];
    int state;                             // +80

    static signed char s_type[];
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
};

class TargetMarker {
public:
    TargetMarker();
    ~TargetMarker();

    // A function-local static, guarded by __cxa_guard_acquire/release.
    __attribute__((used)) static TargetMarker* getInstance()
    {
        static TargetMarker map;
        return &map;
    }

private:
    ASprite* sprite;   // +0
    int markerFrame;   // +4
    int targetFrame;   // +8
    float depth;       // +12
    bool enabled;      // +16
    int offsetX;       // +20
    int offsetY;       // +24
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

struct HudTouchRegion {
    float coordinates[4];
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned int flags;          // +12
    HudTouchRegion touchRegion;  // +16
    unsigned char unknown32[12];
    ASprite* sprite;             // +44
    int frame;                   // +48
    unsigned char unknown52[36];
};

class VirtualButton : public HudElement {
public:
    virtual void update(double elapsed);
    virtual ~VirtualButton() {}

protected:
    int buttonType;  // +88
};

// An object shown on the map, its icon and whether the icon is animated.
struct TrackedObject {
    TrackedObject(LevelObject* object, AnimObject* icon, bool animated)
        : object(object), icon(icon), animated(animated) {}

    LevelObject* object;
    AnimObject* icon;
    bool animated;
};

class MiniMap : public VirtualButton {
public:
    // update is not matched yet; as the key function it keeps the vtable out of this file.
    virtual void update(double elapsed);
    virtual ~MiniMap();
    virtual void draw2d() const;

    void deregisterForMapTracking(LevelObject* object);
    void cleanCarForMapTracking();
    void deregisterAllForMapTracking();
    void registerForMapTracking(LevelObject* object, bool animated);

private:
    typedef std::list<TrackedObject, GameAllocator<TrackedObject> > TrackedObjectList;

    TrackedObjectList trackedObjects;  // +92
};

// Removes the object's icon from the map, if it has one.
void MiniMap::deregisterForMapTracking(LevelObject* object)
{
    if (object->getMapIcon() == -1)
        return;
    for (TrackedObjectList::iterator it = trackedObjects.begin(); it != trackedObjects.end(); ++it) {
        if (object == (*it).object) {
            delete (*it).icon;
            trackedObjects.erase(it);
            return;
        }
    }
}

// Removes the first tracked vehicle that no longer has a scene node.
void MiniMap::cleanCarForMapTracking()
{
    for (TrackedObjectList::iterator it = trackedObjects.begin(); it != trackedObjects.end(); ++it) {
        if ((*it).object && !(*it).object->sceneNode && GameObjectManager::isVehicle((*it).object)) {
            delete (*it).icon;
            trackedObjects.erase(it);
            return;
        }
    }
}

// Removes every tracked object except those of type 21 and 22 and those of type 24 in state 5.
// Retail goes on to the next entry before it tests the type, so an object that is not kept
// removes the entry after its own.
void MiniMap::deregisterAllForMapTracking()
{
    TrackedObjectList::iterator it = trackedObjects.begin();
    while (it != trackedObjects.end()) {
        LevelObject* object = (*it).object;
        if (object) {
            signed char type = LevelObject::s_type[object->typeId];
            ++it;
            if ((unsigned int)(type - 21) <= 1 || (type == 24 && object->state == 5))
                continue;
        }
        delete (*it).icon;
        it = trackedObjects.erase(it);
    }
}

// Adds an icon for the object unless it has none or is tracked already.
void MiniMap::registerForMapTracking(LevelObject* object, bool animated)
{
    if (object->getMapIcon() == -1)
        return;
    for (TrackedObjectList::iterator it = trackedObjects.begin(); it != trackedObjects.end(); ++it) {
        if (object == (*it).object)
            return;
    }
    AnimObject* icon = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\MiniMap.cpp", 90, 1)
        AnimObject();
    icon->sprite = sprite;
    icon->SetAnim(object->getMapIcon());
    trackedObjects.push_back(TrackedObject(object, icon, animated));
}

MiniMap::~MiniMap()
{
    // Retail advances through the link of the node it has just freed.
    for (TrackedObjectList::iterator it = trackedObjects.begin(); it != trackedObjects.end(); ++it) {
        delete (*it).icon;
        trackedObjects.erase(it);
    }
}
