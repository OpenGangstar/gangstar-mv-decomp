// MenuManager.cpp translation unit (Miami file symbol #14740).
//
// Adapted from OpenGangstar/gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuManager.cpp,
// MyMenuFX.cpp, MenuState.h, src/game/hud/MenuManager.h and
// src/game/rendering/RenderFX.h. Their MIT notice is retained in
// ../rendering/WCH-LICENSE.txt. Functions without a WCH counterpart are
// reconstructed from Miami retail assembly.
// The cheat getters and pop are folded in from the legacy-b pool worker, isChapterTexture
// and formatMenuFXText from ui-2 and StrToLower from misc-2.
//
// Miami differences: 23 text slots (WCH 17), 35 widget slots, menu sounds
// through SoundManager::fireAndForget, menu file callbacks through
// glitch::io::IReadFile instead of stdio, and RenderFX text buffering in draw.
// Only the storage these functions touch is named; other members keep their
// offsets as padding.

typedef __builtin_va_list va_list;
#define va_start(list, last) __builtin_va_start(list, last)
#define va_end(list) __builtin_va_end(list)

extern "C" int sprintf(char* destination, const char* format, ...);
extern "C" int strcmp(const char* left, const char* right);
extern "C" char* strcpy(char* destination, const char* source);
struct FILE_;
extern "C" FILE_* fopen(const char* path, const char* mode);
extern "C" int fclose(FILE_* file);
extern "C" void* memset(void*, int, __SIZE_TYPE__);
extern "C" __SIZE_TYPE__ strlen(const char* text);
extern "C" const char* strstr(const char* text, const char* pattern);
extern "C" char* strcat(char* destination, const char* source);
extern "C" const short* _tolower_tab_;

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int, void* where) { return where; }

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

inline void* operator new[](unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

template<class T> inline void SafeDeleteArray(T*& pointer)
{
    delete[] pointer;
    pointer = 0;
}

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X, Y, Z;
};

template<class T> class dimension2d {
public:
    dimension2d(T width, T height) : Width(width), Height(height) {}

    T Width, Height;
};

}

namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

    void grab() const { ++referenceCount; }
    bool drop() const;

private:
    mutable int referenceCount; // +4
};

namespace video {
class ITexture : public IReferenceCounted {
public:
    // STLport string: the text lives in the object until it outgrows the buffer.
    const char* getName() const
    {
        return nameStorage == reinterpret_cast<const char*>(&nameFinish) ? localName : heapName;
    }

private:
    int unknown8;
    union {
        const char* heapName;
        char localName[16];
    };                       // +12
    char* nameFinish;        // +28
    const char* nameStorage; // +32

public:
    const core::dimension2d<int>& getSize() const { return size; }

private:
    core::dimension2d<int> size; // +36
};
} // namespace video

namespace io {
// Partial read-file interface. Only Miami-observed vtable offsets are named.
class IReadFile : public IReferenceCounted {
public:
    virtual ~IReadFile();
    virtual void slot08();
    virtual int read(void* destination, unsigned int size); // +12
    virtual void slot10();
    virtual void slot14();
    virtual bool seek(long offset, bool relative); // +24
    virtual void slot1c();
    virtual long getSize() const; // +32
    virtual long getPos() const;  // +36
};

class CGlfReadFile {
public:
    explicit CGlfReadFile(const char* name);

    unsigned char unknown0[44];
};
} // namespace io
} // namespace glitch

namespace glf {
namespace ios {
enum openflag { OPENFLAG_MAX = 0x7fffffff };
}
}

namespace glitch {
namespace io {
// Partial view of the opened glyph file.
class IGlyphFile {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual int read(void* buffer, unsigned int size); // +12
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual int getSize();       // +48
};

class CGlfFileSystem {
public:
    static IGlyphFile* open(const char* path, glf::ios::openflag flags, bool* found);
};
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

} // namespace ai
} // namespace gameloft

namespace boost {

template<class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            px->drop();
    }

    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }

    void swap(intrusive_ptr& other)
    {
        T* temporary = px;
        px = other.px;
        other.px = temporary;
    }

    // Boost's "safe bool": a pointer to a data member that is null when px is null.
    typedef T* intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    bool operator!() const { return px == 0; }
    T* operator->() const { return px; }
    T* get() const { return px; }

private:
    T* px;
};

} // namespace boost

void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int hint);

template<class T> class GameAllocator {
public:
    static T* allocate(__SIZE_TYPE__ count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
    static void deallocate(T* pointer) { CustomFree(pointer, 0); }
};

namespace std {

template<class T> inline const T& max(const T& a, const T& b) { return a < b ? b : a; }

// STLport destroys a range through these. An inlined constructor leaves a label on this
// ABI, so the blocks after it are not merged with the block before it.
template<class T>
class reverse_iterator {
public:
    explicit reverse_iterator(T* pointer) : current(pointer) {}

    T& operator*() const
    {
        T* element = current;
        return *--element;
    }
    reverse_iterator& operator++()
    {
        --current;
        return *this;
    }
    bool operator!=(const reverse_iterator& other) const { return current != other.current; }

private:
    T* current;
};

// STLport vector; the destructor stays out of line in retail.
template<class T, class Allocator>
class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector();

    __SIZE_TYPE__ size() const { return finish - start; }
    T& operator[](__SIZE_TYPE__ index) { return start[index]; }

    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            new (finish) T(value);
            ++finish;
        } else {
            _M_insert_overflow(finish, value, 1, true);
        }
    }

    void clear() { erase(start, finish); }

    void erase(T* first, T* last)
    {
        if (first != last)
            _M_erase(first, last);
    }

private:
    static T* copyRange(T* first, T* last, T* result)
    {
        for (__PTRDIFF_TYPE__ count = last - first; count > 0; --count) {
            *result = *first;
            ++first;
            ++result;
        }
        return result;
    }

    // A function of its own, as in STLport: the call in erase sets the branch prediction
    // that decides tearDown's registers.
    void _M_erase(T* first, T* last)
    {
        T* newFinish = copyRange(last, finish, first);
        destroyRange(newFinish, finish);
        finish = newFinish;
    }

    static void destroyRange(T* first, T* last)
    {
        for (; first != last; ++first)
            first->~T();
    }

    reverse_iterator<T> rbegin() { return reverse_iterator<T>(finish); }
    reverse_iterator<T> rend() { return reverse_iterator<T>(start); }

    static void destroyReversed(reverse_iterator<T> first, reverse_iterator<T> last)
    {
        for (; first != last; ++first)
            (&*first)->~T();
    }

    // STLport's shape. push_back always passes one element at the end; the tests on
    // fillLength and atEnd fold away but still set the block frequencies.
    void _M_insert_overflow(T* position, const T& value, __SIZE_TYPE__ fillLength, bool atEnd)
    {
        const __SIZE_TYPE__ oldSize = size();
        const __SIZE_TYPE__ length = oldSize + max(oldSize, fillLength);
        T* newStart = Allocator::allocate(length);
        T* newFinish = newStart;
        T* source = start;
        for (__PTRDIFF_TYPE__ count = position - source; count > 0; --count) {
            new (newFinish) T(*source);
            ++source;
            ++newFinish;
        }
        if (fillLength == 1) {
            new (newFinish) T(value);
            ++newFinish;
        } else {
            for (; fillLength > 0; --fillLength) {
                new (newFinish) T(value);
                ++newFinish;
            }
        }
        if (!atEnd) {
            for (__PTRDIFF_TYPE__ count = finish - position; count > 0; --count) {
                new (newFinish) T(*position);
                ++position;
                ++newFinish;
            }
        }
        destroyReversed(rbegin(), rend());
        Allocator::deallocate(start);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }

    T* start;
    T* finish;
    T* endOfStorage;
};

} // namespace std

namespace glitch {
namespace core {
template<class T> class CMatrix4 {
public:
    CMatrix4()
    {
        memset(M, 0, sizeof(M));
        M[0] = static_cast<T>(1);
        M[5] = static_cast<T>(1);
        M[10] = static_cast<T>(1);
        M[15] = static_cast<T>(1);
        definitelyIdentity = true;
    }

    T M[16];
    bool definitelyIdentity; // +64
};

template<class T> class position2d {
public:
    position2d(T x, T y) : X(x), Y(y) {}

    T X, Y;
};

template<class T> class rect {
public:
    rect(T left, T top, T right, T bottom)
        : UpperLeftCorner(left, top), LowerRightCorner(right, bottom) {}

    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};
} // namespace core

namespace video {

enum E_TRANSFORMATION_STATE { ETS_VIEW, ETS_WORLD };
enum E_MATERIAL_TYPE { EMT_TYPE_11 = 11 };

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}

    unsigned char b, g, r, a;
};

class CVertexAttributeMap;

class CMaterial {
public:
    void grab() const { ++referenceCount; }
    void drop() const;
    unsigned char getTechnique() const;

private:
    mutable int referenceCount; // +0
};

class C2DDriver {
public:
    void draw2DRectangle(const core::rect<int>& destination, const core::rect<int>& source,
                         const SColor* colors, const core::rect<int>* clip);
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char* name, const char* path);
    void removeTexture(ITexture* texture);
    void removeTexture(boost::intrusive_ptr<ITexture>& texture);
};

} // namespace video
} // namespace glitch

glitch::video::CTextureManager* GetTextureManager();

typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePtr;
typedef boost::intrusive_ptr<glitch::video::CMaterial> MaterialPtr;

// Retail calls the material pointer's destructor out of line.
namespace boost {
template<> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
}

namespace GS3DStuff {
MaterialPtr CreateMaterial(const char* texture, glitch::video::E_MATERIAL_TYPE type);
}

class MenuWidget;

namespace gameswf {
struct render_state;
struct fn_call;
class player_context;

void free_internal(void* buffer, unsigned int size);

class character;

class root {
public:
    void flush_buffered_text();

    unsigned char unknown0[16];
    gameswf::character* movie; // +16
};

class tu_string {
public:
    tu_string(const char* text);
    ~tu_string()
    {
        if (m_heap.m_all_ones == -1)
            free_internal(m_heap.m_buffer, m_heap.m_capacity);
    }

private:
    struct Local {
        signed char m_size;
        char m_buffer[19];
    };

    struct Heap {
        signed char m_all_ones;
        int m_size;
        int m_capacity;
        char* m_buffer;
        unsigned int m_flags;
    };

    union {
        Local m_local;
        Heap m_heap;
    };
};

class as_value {
public:
    enum type { UNDEFINED = 0, NUMBER = 2 };

    as_value() : m_flags(0), m_type(UNDEFINED) {}
    as_value(int value)
    {
        m_type = NUMBER;
        m_flags = 0;
        const double number = value;
        __builtin_memcpy(m_number, &number, sizeof(number));
    }
    as_value(const char* text) : m_flags(0), m_type(UNDEFINED) { set_string(text); }
    ~as_value() { drop_refs(); }

    as_value& operator=(const as_value& other);
    void set_string(const char* text);
    void set_double(double value);
    double to_number() const;
    void drop_refs();

private:
    unsigned char m_flags; // +0
    unsigned char m_type;  // +1
    // The double sits at +4, so it is copied in rather than assigned.
    unsigned int m_number[2]; // +4
};

class character {
public:
    virtual void slot0();
    virtual void slot1();
    virtual bool is(int type); // +8
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual bool set_member(const tu_string& name, const as_value& value); // +28
    virtual bool get_member(const tu_string& name, as_value* value); // +32
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual int get_play_state() const; // +152

    bool get_visible() const { return visible; }

    void set_visible(bool value) { visible = value; }

private:
    unsigned char unknown4[167];
    bool visible; // +171
};

// Shared flag of a weak pointer: cleared when the object goes away.
struct weak_proxy {
    int refCount;
    bool alive;

    static void operator delete(void* pointer)
    {
        if (pointer)
            free_internal(pointer, 0);
    }
    void add_ref() { ++refCount; }
    void drop_ref()
    {
        if (--refCount == 0)
            delete this;
    }
};

template <class T> class smart_ptr {
public:
    void operator=(T* value)
    {
        if (value != m_ptr) {
            if (m_ptr)
                m_ptr->drop_ref();
            m_ptr = value;
            if (m_ptr)
                m_ptr->add_ref();
        }
    }
    T* operator->() const { return m_ptr; }

private:
    T* m_ptr;
};

// A dead object drops the proxy and reads as null.
template <class T> struct weak_ptr {
    void check_proxy()
    {
        if (m_ptr) {
            if (!m_proxy->alive) {
                m_proxy = 0;
                m_ptr = 0;
            }
        }
    }
    T* get_ptr()
    {
        check_proxy();
        return m_ptr;
    }

    smart_ptr<weak_proxy> m_proxy;
    T* m_ptr;
};

template<class T> class array {
public:
    array() : m_buffer(0), m_size(0), m_buffer_size(0) {}
    ~array()
    {
        resize(0);
        reserve(0);
    }

    void reserve(int new_capacity);
    void resize(int new_size)
    {
        int old_size = m_size;
        for (int i = new_size; i < old_size; i++)
            (m_buffer + i)->~T();
        if (new_size != 0 && new_size > m_buffer_size)
            reserve(new_size + (new_size >> 1));
        for (int i = old_size; i < new_size; i++)
            new (m_buffer + i) T();
        m_size = new_size;
    }

    int size() const { return m_size; }
    T& operator[](int index) { return m_buffer[index]; }

    T* m_buffer;
    int m_size;
    int m_buffer_size;
};

enum orientation_mode {
    ORIENTATION_0 = 0
};

// Inlined late, so that the loop in ~MenuManager keeps the array pointer (see MenuState.cpp).
extern template class array<MenuWidget*>;

void register_as_native_function(const char* name, void (*function)(const fn_call& call));
} // namespace gameswf

extern bool bIsInCutScene;

class StateMachine {
public:
    double getTimeStamp() const;

    static bool s_isInMainMenu;
};

class DayTime {
public:
    static DayTime s_dayTime;

private:
    unsigned char before28[28];

public:
    bool paused; // +28, name provisional
};

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int size);

private:
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char* filename, int mode);
    virtual ~ResStream();

private:
    bool unknown1053;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream& stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int ReadInt();
    char* ReadAndAllocateString();

private:
    Stream* stream;
    bool swapBytes;
};

namespace Structs {
struct CarRental {
    char* name;    // +0x00
    int fields[3]; // +0x04

    // Retail keeps this header-inline reader as a WEAK copy here; the unit lists
    // it in kept_weak. Its only caller is MenuManager::setup.
    void Read(DataStream& stream)
    {
        name = stream.ReadAndAllocateString();
        fields[0] = stream.ReadInt();
        fields[1] = stream.ReadInt();
        fields[2] = stream.ReadInt();
    }
};
} // namespace Structs

class StringManager {
public:
    const char* getString(int id) const;
    const char* getFontName() const;

    static const char* LANGUAGES[];

    unsigned int unknown0;
    int language;                // +4
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

struct ViewportRect {
    int getWidth() const { return right - left; }
    int getHeight() const { return bottom - top; }

    int left;
    int top;
    int right;
    int bottom;
};

struct RenderTarget {
    unsigned char unknown0[20];
    ViewportRect viewport;
};

namespace glitch {
namespace video {
class IVideoDriver {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void beginScene2D();
    virtual void endScene2D();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual void unknown17();
    virtual void unknown18();
    virtual void setTransform(glitch::video::E_TRANSFORMATION_STATE state,
                              const glitch::core::CMatrix4<float>& matrix); // +76

    void setMaterial(const MaterialPtr& material, unsigned char technique,
                     const boost::intrusive_ptr<glitch::video::CVertexAttributeMap>* attributeMap);

    const ViewportRect& getViewPort() const { return targetsEnd[-1]->viewport; }
    glitch::video::CTextureManager* getTextureManager() const { return textureManager; }

private:
    unsigned char unknownFields[204 - 4];
    RenderTarget** targetsEnd;                      // +204
    unsigned char unknown208[224 - 208];
    glitch::video::CTextureManager* textureManager; // +224
};
} // namespace video
} // namespace glitch

typedef glitch::video::IVideoDriver VideoDriver;

class Device {
public:
    VideoDriver* getVideoDriver() const { return driver; }
    glitch::video::C2DDriver* get2DDriver() const { return driver2D; }

private:
    unsigned char unknown0[16];
    VideoDriver* driver;                // +16
    glitch::video::C2DDriver* driver2D; // +20
};

class Application {
public:
    static Application* GetInstance();
    Device* GetDevice() const { return device; }
    StringManager* GetStringManager() const { return stringManager; }
    friend class MenuManager;

private:
    unsigned char unknown0[0x179bc];
    Device* device; // +0x179bc
    unsigned char unknown179c0[0x179e0 - 0x179c0];
    StringManager* stringManager; // +0x179e0
};

class Map {
public:
    static Map* getInstance();
    static Map* getGMapInstance();
    void draw();
};

class MiniMap {
public:
    unsigned char unknown0[44];
    int unknown44;
};

class CHudManager {
public:
    unsigned char unknown0[156];
    MiniMap* miniMap; // +156

    static CHudManager* s_hudManager;
};

// One rectangle of the cheat sequence, in screen coordinates.
struct TouchRegion {
    TouchRegion() : left(0), top(0), right(0), bottom(0) {}
    TouchRegion(float left, float top, float right, float bottom)
        : left(left), top(top), right(right), bottom(bottom) {}
    TouchRegion(const TouchRegion& other)
        : left(other.left), top(other.top), right(other.right), bottom(other.bottom) {}

    float left;
    float top;
    float right;
    float bottom;
};

struct TouchPoint {
    unsigned char unknown0[4];
    short x; // +4
    short y; // +6
};

class TouchScreenBase {
public:
    virtual void unknown00();
    virtual void unknown04();
    virtual void unknown08();
    virtual void unknown0c();
    virtual void unknown10();
    virtual void unknown14();
    virtual void unknown18();
    virtual void unknown1c();
    virtual void unknown20();
    virtual void unknown24();
    virtual void unknown28();
    virtual void unknown2c();
    virtual void unknown30();
    virtual bool isRegionPressed(const TouchRegion& region); // +0x34
    virtual void unknown38();
    virtual void unknown3c();
    virtual const TouchPoint* getTouchPoint(long id); // +0x40

    int getTouchIDList(long* ids, unsigned int capacity) const;
    void clear();

    static TouchScreenBase* s_touchScreenBase;
};

class MenuWidget;

class MenuWidgetListener {
public:
    virtual void unknown00();
    virtual void unknown04();
    virtual void unknown08();
    virtual void unknown0c();
    virtual void unknown10();
    virtual void unknown14();
    virtual void unknown18();
    virtual void unknown1c();
    virtual void unknown20();
    virtual void unknown24();
    virtual void unknown28();
    virtual void unknown2c();
    virtual void unknown30();
    virtual void unknown34();
    virtual void unknown38();
    virtual void Notify(MenuWidget* widget, int event); // +0x3c
};

class MenuWidget {
public:
    explicit MenuWidget(const char* name);
    ~MenuWidget();
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void UpdateLocalization(); // +24
    bool IsVisible() const;
    MenuWidgetListener* GetListener();
    gameswf::character* character() const { return m_character; }

private:
    gameswf::character* m_character; // +4
    unsigned char unknown8[12];
};

// Class sizes are the retail allocation sizes.
namespace Widgets {
class MainMenu : public MenuWidget {
public:
    MainMenu();

private:
    unsigned char unknown20[36];
};

class IGMenu : public MenuWidget {
public:
    IGMenu();

private:
    unsigned char unknown20[56];
};

class Objective : public MenuWidget {
public:
    Objective();

private:
    unsigned char unknown20[8];
};

class Shop : public MenuWidget {
public:
    Shop();

private:
    unsigned char unknown20[56];
};

class MapLegend : public MenuWidget {
public:
    MapLegend();

private:
    unsigned char unknown20[36];
};

class Corruption : public MenuWidget {
public:
    Corruption();

private:
    unsigned char unknown20[4];
};

class Mission : public MenuWidget {
public:
    Mission();

private:
    unsigned char unknown20[12];
};

class Volumes : public MenuWidget {
public:
    Volumes();

    static int s_playlist;

private:
    unsigned char unknown20[4];
};

class Controls : public MenuWidget {
public:
    Controls();

private:
    unsigned char unknown20[8];
};

class Language : public MenuWidget {
public:
    Language();

private:
    unsigned char unknown20[4];
};

class Achievement : public MenuWidget {
public:
    Achievement();

private:
    unsigned char unknown20[4];
};

class Achievements : public MenuWidget {
public:
    Achievements();

private:
    unsigned char unknown20[124];
};

class Statistics : public MenuWidget {
public:
    Statistics();

private:
    unsigned char unknown20[336];
};

class Help : public MenuWidget {
public:
    Help();

private:
    unsigned char unknown20[4];
};

class About : public MenuWidget {
public:
    About();

private:
    unsigned char unknown20[132];
};

class Title : public MenuWidget {
public:
    Title();

private:
    unsigned char unknown20[4];
};

class Money : public MenuWidget {
public:
    Money();
};

class ContentBox : public MenuWidget {
public:
    ContentBox();
};

class Arrows : public MenuWidget {
public:
    Arrows();
    void ResetCurrentPage();
    void SetCurrentPage(bool next);

private:
    unsigned char unknown20[8];
};

class BackgroundInGame : public MenuWidget {
public:
    BackgroundInGame();
};

class BlackTopBar : public MenuWidget {
public:
    BlackTopBar();
};

class BackgroundMainMenu : public MenuWidget {
public:
    BackgroundMainMenu();
};

class Confirm : public MenuWidget {
public:
    Confirm(const char* name);

private:
    unsigned char unknown20[8];
};

class Tutorial : public MenuWidget {
public:
    Tutorial(const char* name);
    bool IsCursorPressed() const;

private:
    unsigned char unknown20[24];
};

class BlockingTutorial : public MenuWidget {
public:
    BlockingTutorial();

private:
    unsigned char unknown20[24];
};

class GameSetting : public MenuWidget {
public:
    GameSetting();

private:
    unsigned char unknown20[8];
};

class BlackBox : public MenuWidget {
public:
    BlackBox();

private:
    unsigned char unknown20[4];
};

class ConfirmPayment : public MenuWidget {
public:
    ConfirmPayment();

private:
    unsigned char unknown20[12];
};

class DemoBuy : public MenuWidget {
public:
    DemoBuy();
};

class BackgroundDemoBuy : public MenuWidget {
public:
    BackgroundDemoBuy();
};
} // namespace Widgets

class RenderFX {
public:
    struct Event;
    struct Cursor {
        Cursor();

        float x;
        float y;
        float z;
        int pressed;
    };

    class EventListener {
    public:
        virtual void OnEvent(Event& event) = 0;
        virtual void OnFSCommand(const char* command, const char* args) = 0;
        virtual bool CanHandleEvent(Event&) { return true; }
    };

    struct InitializationParameters {
        InitializationParameters()
            : driver(0), textureLoader(0), outlineWidth(0), outlineHeight(0),
              bitmapWidth(0), bitmapHeight(0), unknown24(0), glyphOption(true), scale(1.0f)
        {
        }

        VideoDriver* driver;                                                                 // +0
        glitch::video::ITexture* (*textureLoader)(const char* name, int width, int height); // +4
        int outlineWidth;
        int outlineHeight;
        int bitmapWidth;
        int bitmapHeight;
        int unknown24;
        bool glyphOption;
        float scale;
    };

    static void Initialize(InitializationParameters& parameters);
    static void Finalize();

    virtual ~RenderFX();
    virtual bool Load(const char* file, gameswf::player_context* context);
    virtual void Unload();
    virtual void Update(int elapsed, bool force);
    virtual void UpdateCursor(Cursor& cursor, int elapsed);

    gameswf::character* Find(const char* name);
    void SetFocus(gameswf::character* character, int controller);
    void SetVisible(const char* characterName, bool visible);
    void InvokeASCallback(const char* target, const char* method, const gameswf::as_value* args, int argCount);
    void SetText(gameswf::character* character, const char* text, bool html);
    void ReplaceTexture(const char* name, glitch::video::ITexture* texture);
    void SetTextBufferingEnabled(bool enabled);
    void SetOrientation(gameswf::orientation_mode mode);
    void SetViewport(int x, int y, int width, int height);
    void Render();
    void PreloadGlyphs(gameswf::character* root);
    static void ClearFonts(gameswf::player_context* context);
    void FormatText(gameswf::character* character, const char* format, ...);
    void FormatHTML(gameswf::character* character, const char* format, ...);
    void SetInputBehavior(int behavior);
    gameswf::character* GetFlashRoot() const;
    gameswf::root* GetRoot() const;
    gameswf::array<gameswf::character*>& FindCharacters(gameswf::character* parent, const char* name, int flags);
    void RegisterDisplayCallback(gameswf::character* character,
                                 void (*callback)(gameswf::render_state& state, void* user), void* user);

private:
    unsigned char unknown4[252];
};

class MenuState;

class MenuFX : public RenderFX, public RenderFX::EventListener {
public:
    MenuFX();
    virtual ~MenuFX();

    // Miami State vtable through UpdateLocalization (slot 14, +56).
    class State {
    public:
        virtual ~State();
        virtual void Create();
        virtual void Show();
        virtual void Hide();
        virtual void GotFocus();
        virtual void LostFocus();
        virtual void Update();
        virtual void Update(int elapsed);
        virtual void UpdateBackground();
        virtual void UpdateBackground(int elapsed);
        virtual void OnEvent(Event& event);
        virtual void OnFSCommand(const char* command, const char* args);
        virtual bool CanHandleEvent(Event& event);
        virtual void UpdateLocalization();

        const char* getName() const { return name; }
        gameswf::character* getCharacter() { return character.get_ptr(); }

    private:
        MenuFX* menu;  // +4
        char name[64]; // +8
        gameswf::weak_ptr<gameswf::character> character; // +72
    };

    virtual void Unload();
    virtual void Update(int elapsed, bool force);
    virtual void OnEvent(Event& event);
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(Event& event);
    virtual void SetFocusDefault();
    virtual void PushMenu(const char* name);
    virtual void SwitchMenu(const char* name);
    virtual void PopMenu();

    MenuState* GetState(const char* name);
    MenuState* GetCurrentState();
    void RegisterState(State* state, const char* name);

    gameswf::array<State*> m_registeredStates; // +260
    unsigned char unknown272[8];
    int depth; // +280
    unsigned char unknown284[8];
};

class MenuState : public MenuFX::State {
public:
    static bool s_isAnimatedHide;

    int GetDepth() const;

private:
    unsigned char unknown80[32];
};

namespace Menus {
class MainMenu : public MenuState {
public:
    MainMenu();

private:
    unsigned char unknown112[4];
};

class Map : public MenuState {
public:
    Map();

private:
    unsigned char unknown112[8];
};

class ServiceMissions : public MenuState {
public:
    ServiceMissions();

private:
    unsigned char unknown112[4];
};

class ServiceWeaponShop : public MenuState {
public:
    ServiceWeaponShop(const char* name);

private:
    unsigned char unknown112[12];
};

class ServiceCarRental : public MenuState {
public:
    ServiceCarRental(const char* name);

private:
    unsigned char unknown112[8];
};

class ServiceCorruption : public MenuState {
public:
    ServiceCorruption();
};

class OptionVolumes : public MenuState {
public:
    OptionVolumes();

private:
    unsigned char unknown112[4];
};

class OptionControls : public MenuState {
public:
    OptionControls();
};

class OptionLanguage : public MenuState {
public:
    OptionLanguage();
};

class OptionGameSettings : public MenuState {
public:
    OptionGameSettings();
    void Refresh();

private:
    unsigned char unknown112[52];
};

class InfoHelp : public MenuState {
public:
    InfoHelp();

private:
    unsigned char unknown112[4];
};

class InfoAbout : public MenuState {
public:
    InfoAbout();

private:
    unsigned char unknown112[4];
};

class InfoAchievements : public MenuState {
public:
    InfoAchievements();

private:
    unsigned char unknown112[4];
};

class InfoStatistics : public MenuState {
public:
    InfoStatistics();

private:
    unsigned char unknown112[4];
};

class Confirm : public MenuState {
public:
    Confirm(const char* name);

private:
    unsigned char unknown112[8];
};

class Achievement : public MenuState {
public:
    Achievement();

private:
    unsigned char unknown112[4];
};

class BlockingTutorial : public MenuState {
public:
    BlockingTutorial();
};

class Tutorial : public MenuState {
public:
    Tutorial(const char* name);
};

class InGameWeaponShop : public MenuState {
public:
    InGameWeaponShop();

private:
    unsigned char unknown112[12];
};

class InGameCarRental : public MenuState {
public:
    InGameCarRental();

private:
    unsigned char unknown112[8];
};

class CarRepair : public MenuState {
public:
    CarRepair();

private:
    unsigned char unknown112[8];
};

class CopBribe : public MenuState {
public:
    CopBribe();

private:
    unsigned char unknown112[8];
};

class Minisave : public MenuState {
public:
    Minisave();

private:
    unsigned char unknown112[8];
};

class Splash : public MenuState {
public:
    Splash();
};
} // namespace Menus

class MyMenuFX : public MenuFX {
public:
    void ClearStates();
    void ClearFocus();
};

struct GlyphOptimizerEntry {
    const char* name;
    const char* suffix;
    const char* field;
};

// The low half of WeaponShopEntry::code; the high half selects the item of that type.
enum ShopItemType { ShopItemHealth = 133, ShopItemWeapon = 251 };

struct WeaponShopEntry {
    int price;
    int code;
    int textId;
    const char* frame;
    bool restricted;  // sold only when the shop state's inGame flag is set
};

class MenuManager {
public:
    // Underlying range left at int width; Miami uses 23 slots.
    enum eText {
        CarName,
        Copyright,
        CutsceneDialog,
        CutsceneSkipButton,
        FailureEvent,
        FailureCause,
        FailureTouchScreen,
        LoadingTitle,
        LoadingPerc,
        MissionObjective,
        NewMissionObjective,
        MissionCompleted,
        MissionTitle,
        RaceTimer,
        SplashTouchScreen,
        SplashMoreGames,
        Timer,
        Warning,
        Disclaimer,
        RacePosition,
        ChrName1,
        ChrName2,
        LoadingCinema,
        TextCount,
        TextForceInt = 0x7fffffff
    };

    MenuManager();
    virtual ~MenuManager();

    void setup();
    void tearDown();
    void cleanupMap();

    static MenuManager* getInstance();
    void resetSwipe();

    void resetWidgetVisibility();
    void setTutorialIds(int id, int textId);
    bool getTutorialIds(int& id, int& textId) const;
    void setRepairCost(int cost);
    int getRepairCost() const;
    bool areCheatsUnlocked() const;
    void allowCheatsUnlock(bool allow);
    bool isCheatsUnlockAllowed() const;
    int getPlaylist() const;
    bool isClearingFocus() const;
    MyMenuFX* getMenuFX();
    int getDepth() const;
    int getTouchCount() const { return touchCount; }
    int isInGameMenu() const;
    int consumedCursors() const;
    void consumeCursor();
    int getCharAutoLineFeed();
    int getTextId(eText slot) const;
    const char* getText(eText slot) const;
    bool enableAsianFont(bool enabled);
    void enableAnims(bool enable);
    bool areAnimsEnabled() const;
    bool hasTutorialActive() const;
    void resetHasTutorialActive();
    void hideChapterIntro();
    void formatMenuFXText(const char* name, const char* format, ...);
    void formatMenuFXText(gameswf::character* character, const char* format, ...);
    void setMenuFXText(gameswf::character* character, const char* text, bool html, bool resize);
    void setMenuFXText(const char* name, const char* text, bool html, bool resize);
    int getTextWidth(eText text) const;
    void showTexts();
    void hideTexts();
    void hideDialogArrow();
    void showDialogArrow();
    bool setText(eText slot, int textId, int* arguments);
    bool setText(eText slot, const char* text, int* arguments);
    const char* GetCurrentStateName() const;
    void topSetVisible(bool visible);
    void UpdateLocalisationInt();
    bool isCurrentState(const char* name) const;
    MenuState* getState(const char* name) const;
    void pop(bool silent);
    void popTo(const char* name, bool popTarget, bool silent);
    void hideTutorial();
    void closeTutorial();
    void forceCloseTutorial();
    void push(const char* name, bool keep);
    void showTutorial();
    void popAll(bool silent);
    void updateLocalization();
    bool updateWidgetVisibility();
    void initMap();
    void update(StateMachine* machine);
    void draw(const StateMachine* machine);
    void drawLowMemory();
    void _drawMap() const;
    void switchTo(const char* name, bool silent);
    void clearFocus();
    void preloadGlyphs(bool clearFonts);
    static const GlyphOptimizerEntry s_GlypOptimizerData[14]; // .data.rel.ro in retail
    void swapTexture(bool restore);
    static void freeTexture(const char* name);
    void showChapterIntro(int chapter, int part, int count, int titleId, int subtitleId, int style);

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index >= 0 && index < widgets.size() ? widgets.m_buffer[index] : 0;
    }

    friend void chapterIntroEndCallback(const gameswf::fn_call&);
    friend glitch::video::ITexture* SwfTextureLoader(const char*, int, int);

    static int s_currentSequenceId;
    static int s_swipeDistance;
    static int s_swipeDistanceY;
    static int s_swipeCycles;
    static int s_swipeLastPosition;
    static int s_swipeLastPositionY;
    static int s_screenWidth;
    static int s_screenHeight;
    static bool s_swipeAction;
    static bool s_clickAction;
    static bool s_waitForRelease;
    static bool s_canRelease;
    static TouchRegion s_cheatActivationZones[2];
    static const int s_cheatActivationSequence[8];
    static Structs::CarRental** s_CarRentalData;
    static int s_CarRentalDataCount;
    static const int s_GlypOptimizerDataCount;
    static const int s_WeaponShopDataCount;
    static const WeaponShopEntry s_WeaponShopData[12];

private:
    struct OwnedBuffer {
        OwnedBuffer();
        ~OwnedBuffer()
        {
            if (data)
                CustomFree(data, 0);
        }

        void* data;
        int unknown4;
        int unknown8;
    };

    int unknown4;
    int unknown8;
    int unknown12;
    int unknown16;
    int unknown20;
    int unknown24;
    unsigned char unknown28[12];
    float unknown40;
    int unknown44;
    int unknown48;
    int unknown52;
    int unknown56;
    int mapMode;         // +60
    float unknown64;
    int mapDepth;        // +68, menu depth of the "Map" state (0 outside it)
    int tutorialId;      // +72
    int tutorialTextId;  // +76
    int repairCost;      // +80
    OwnedBuffer buffer;  // +84
    RenderFX::Cursor cursors[4]; // +96
    int touchIds[4];     // +160, -1 for a free slot
    int touchCount;      // +176
    MyMenuFX* menuFX;    // +180
    int transitionTimer; // +184
    bool transitionPending; // +188, cleared by resetWidgetVisibility
    bool clearingFocus;  // +189
    int textIds[TextCount];                    // +192
    const char* texts[TextCount];              // +284
    gameswf::character* textClips[TextCount];  // +376
    int transitionStep;  // +468
    bool asianFont;      // +472
    bool animsEnabled;   // +473
    bool cheatsUnlocked; // +474
    bool cheatsUnlockAllowed; // +475
    bool tutorialActive; // +476
    unsigned int consumedCursorCount; // +480
    int dialogY;
    gameswf::array<MenuWidget*> widgets; // +488
    bool unknown500;
    unsigned char unknown501[3];
    bool unknown504;
    int chapter;           // +508
    int part;              // +512
    int chapterIntroState; // +516
};


enum {
    SOUND_MENU_SWITCH = 97,
    SOUND_CHEATS_UNLOCKED = 105,
    WIDGET_ARROWS = 18,
    WIDGET_TUTORIAL = 23,
    CHEAT_SEQUENCE_LENGTH = 8,
    MAX_TOUCHES = 64,
};

// The unit is built with -fno-data-sections, because retail reaches the chapter texture
// statics and the formatMenuFXText buffer from one section anchor. Retail scatters these
// strings, so each names the section that -fdata-sections would give it.
static const char menuMapStateName[]
    __attribute__((section(".rodata._ZL16menuMapStateName"))) = "Map";
static const char chapterIntroTarget[]
    __attribute__((section(".rodata._ZL18chapterIntroTarget"))) = "_root";
static const char chapterIntroMethod[]
    __attribute__((section(".rodata._ZL18chapterIntroMethod"))) = "showChapterIntro";
static const char hideChapterIntroMethod[]
    __attribute__((section(".rodata._ZL22hideChapterIntroMethod"))) = "hideChapterIntro";
static const char menuFXSmallFontOpen[]
    __attribute__((section(".rodata._ZL19menuFXSmallFontOpen"))) = "<font size=\"90%%\">";
static const char carNameTextName[]
    __attribute__((section(".rodata._ZL15carNameTextName"))) = "Texts.txtCarName";
static const char copyrightTextName[]
    __attribute__((section(".rodata._ZL17copyrightTextName"))) = "Texts.txtCopyright";
static const char cutsceneDialogTextName[]
    __attribute__((section(".rodata._ZL22cutsceneDialogTextName"))) = "Texts.txtCutsceneDialog";
static const char yMember[]
    __attribute__((section(".rodata._ZL7yMember"))) = "_y";
static const char cutsceneSkipButtonTextName[]
    __attribute__((section(".rodata._ZL26cutsceneSkipButtonTextName"))) = "Texts.txtCutsceneSkipButton";
static const char failureEventTextName[]
    __attribute__((section(".rodata._ZL20failureEventTextName"))) = "Texts.txtFailureEvent";
static const char failureCauseTextName[]
    __attribute__((section(".rodata._ZL20failureCauseTextName"))) = "Texts.txtFailureCause";
static const char failureTouchScreenTextName[]
    __attribute__((section(".rodata._ZL26failureTouchScreenTextName"))) = "Texts.txtFailureTouchScreen";
static const char loadingTitleTextName[]
    __attribute__((section(".rodata._ZL20loadingTitleTextName"))) = "Texts.txtLoadingTitle";
static const char loadingPercTextName[]
    __attribute__((section(".rodata._ZL19loadingPercTextName"))) = "Texts.txtLoadingPerc";
static const char missionObjectiveTextName[]
    __attribute__((section(".rodata._ZL24missionObjectiveTextName"))) = "Texts.txtMissionObjective";
static const char newMissionObjectiveTextName[]
    __attribute__((section(".rodata._ZL27newMissionObjectiveTextName"))) = "Texts.txtNewMissionObjective";
static const char missionCompletedTextName[]
    __attribute__((section(".rodata._ZL24missionCompletedTextName"))) = "Texts.txtMissionCompleted";
static const char missionTitleTextName[]
    __attribute__((section(".rodata._ZL20missionTitleTextName"))) = "Texts.txtMissionTitle";
static const char raceTimerTextName[]
    __attribute__((section(".rodata._ZL17raceTimerTextName"))) = "Texts.txtRaceTimer";
static const char splashTouchScreenTextName[]
    __attribute__((section(".rodata._ZL25splashTouchScreenTextName"))) = "Texts.txtSplashTouchScreen";
static const char splashMoreGamesTextName[]
    __attribute__((section(".rodata._ZL23splashMoreGamesTextName"))) = "Texts.txtSplashMoreGames";
static const char timerTextName[]
    __attribute__((section(".rodata._ZL13timerTextName"))) = "Texts.txtTimer";
static const char warningTextName[]
    __attribute__((section(".rodata._ZL15warningTextName"))) = "Texts.txtWarning";
static const char disclaimerTextName[]
    __attribute__((section(".rodata._ZL18disclaimerTextName"))) = "Texts.txtDisclaimer";
static const char racePositionTextName[]
    __attribute__((section(".rodata._ZL20racePositionTextName"))) = "Texts.txtRacePosition";
static const char chrName1TextName[]
    __attribute__((section(".rodata._ZL16chrName1TextName"))) = "Texts.txtChrName1";
static const char chrName2TextName[]
    __attribute__((section(".rodata._ZL16chrName2TextName"))) = "Texts.txtChrName2";
static const char loadingCinemaTextName[]
    __attribute__((section(".rodata._ZL21loadingCinemaTextName"))) = "Texts.txtLoadingCinema";
static const char textWidthMember[]
    __attribute__((section(".rodata._ZL15textWidthMember"))) = "textWidth";
static const char textsClipName[]
    __attribute__((section(".rodata._ZL13textsClipName"))) = "Texts";
static const char dialogArrowName[]
    __attribute__((section(".rodata._ZL15dialogArrowName"))) = "dialogArrow";
static const char textHeightMember[]
    __attribute__((section(".rodata._ZL16textHeightMember"))) = "textHeight";
static const char optionGameSettingsStateName[]
    __attribute__((section(".rodata._ZL27optionGameSettingsStateName"))) = "OptionGameSettings";
static const char menuManagerSourcePath[]
    __attribute__((section(".rodata._ZL21menuManagerSourcePath"))) = "..\\..\\..\\project_vs2008/..\\sources\\Game\\Menus\\MenuManager.cpp";
static const char emptyTexturePath[]
    __attribute__((section(".rodata._ZL16emptyTexturePath"))) = "./1x1.bmp";
static const char splashTexturePath[]
    __attribute__((section(".rodata._ZL17splashTexturePath"))) = "./splash.bmp";
static const char chapterTwoTexturePath[]
    __attribute__((section(".rodata._ZL21chapterTwoTexturePath"))) = "./chapter2-2.bmp";
static const char tutorialStateName[]
    __attribute__((section(".rodata._ZL17tutorialStateName"))) = "Tutorial";
static const char rentalFilePath[]
    __attribute__((section(".rodata._ZL14rentalFilePath"))) = "./CarRentals.gmap";
static const char chapterTexturesPath[]
    __attribute__((section(".rodata._ZL19chapterTexturesPath"))) = "./ChapterTextures.array";
static const char newMenuPath[]
    __attribute__((section(".rodata._ZL11newMenuPath"))) = "./newmenu.fua";
static const char confirmWidgetName[]
    __attribute__((section(".rodata._ZL17confirmWidgetName"))) = "widgetConfirm";
static const char carRepairWidgetName[]
    __attribute__((section(".rodata._ZL19carRepairWidgetName"))) = "widgetCarRepair";
static const char tutorialWidgetName[]
    __attribute__((section(".rodata._ZL18tutorialWidgetName"))) = "widgetTutorial";
static const char splashKoreanWidgetName[]
    __attribute__((section(".rodata._ZL22splashKoreanWidgetName"))) = "widgetSplashKorean";
static const char splashJapaneseWidgetName[]
    __attribute__((section(".rodata._ZL24splashJapaneseWidgetName"))) = "widgetSplashJapanese";
static const char splashWidgetName[]
    __attribute__((section(".rodata._ZL16splashWidgetName"))) = "widgetSplash";
static const char retroEffectWidgetName[]
    __attribute__((section(".rodata._ZL21retroEffectWidgetName"))) = "widgetRetroEffect";
static const char unusedStateName[]
    __attribute__((section(".rodata._ZL15unusedStateName"))) = "dummy";
static const char weaponShopStateName[]
    __attribute__((section(".rodata._ZL19weaponShopStateName"))) = "ServiceWeaponShop";
static const char carRentalStateName[]
    __attribute__((section(".rodata._ZL18carRentalStateName"))) = "ServiceCarRental";
static const char confirmStateName[]
    __attribute__((section(".rodata._ZL16confirmStateName"))) = "Confirm";
static const char flushTextName[]
    __attribute__((section(".rodata._ZL13flushTextName"))) = "flush_text";
static const char chapterIntroEndName[]
    __attribute__((section(".rodata._ZL19chapterIntroEndName"))) = "chapterIntroEndCallback";

static int s_chapterTexturesCount;
static const char** s_chapterTexturesNames;

// Textures loaded for the SWF, and the textures shown for each chapter.
static std::vector<TexturePtr, GameAllocator<TexturePtr> > s_textures;
static glitch::video::ITexture** s_chapterTextures;

// The cheat zones at 480x320; update scales them to the viewport.
static TouchRegion s_cheatActivationZonesReference[2] = {
    TouchRegion(0.0f, 0.0f, 100.0f, 50.0f),
    TouchRegion(380.0f, 0.0f, 480.0f, 50.0f),
};

int MenuManager::s_screenWidth;
int MenuManager::s_screenHeight;
bool MenuManager::s_swipeAction;
bool MenuManager::s_clickAction;
bool MenuManager::s_waitForRelease;
bool MenuManager::s_canRelease;
TouchRegion MenuManager::s_cheatActivationZones[2];
Structs::CarRental** MenuManager::s_CarRentalData;
int MenuManager::s_CarRentalDataCount;
int MenuManager::s_currentSequenceId;
const int MenuManager::s_GlypOptimizerDataCount = 14;
const int MenuManager::s_WeaponShopDataCount = 12;
const int MenuManager::s_cheatActivationSequence[8] = { 0, 0, 1, 1, 0, 1, 1, 0 };

// The swipe being followed. -1 means none.
int MenuManager::s_swipeDistance
    __attribute__((section(".data._ZN11MenuManager15s_swipeDistanceE"))) = -1;
int MenuManager::s_swipeDistanceY
    __attribute__((section(".data._ZN11MenuManager16s_swipeDistanceYE"))) = -1;
int MenuManager::s_swipeCycles
    __attribute__((section(".data._ZN11MenuManager13s_swipeCyclesE"))) = -1;
int MenuManager::s_swipeLastPosition
    __attribute__((section(".data._ZN11MenuManager19s_swipeLastPositionE"))) = -1;
int MenuManager::s_swipeLastPositionY
    __attribute__((section(".data._ZN11MenuManager20s_swipeLastPositionYE"))) = -1;

// The cursor to keep feeding while the manager waits for its release, or -1.
int gTempCursorID
    __attribute__((section(".data.gTempCursorID"))) = -1;

void MenuManager::resetSwipe()
{
    s_swipeDistance = -1;
    s_swipeDistanceY = -1;
    s_swipeCycles = -1;
    s_swipeLastPosition = -1;
    s_swipeLastPositionY = -1;
}

void MenuManager::resetWidgetVisibility() { transitionPending = false; }

void MyMenuFX::ClearStates()
{
    for (int index = 0; index < m_registeredStates.size(); ++index)
        delete m_registeredStates[index];
    m_registeredStates.resize(0);
}

void MenuManager::setTutorialIds(int id, int textId)
{
    tutorialId = id;
    tutorialTextId = textId;
}

bool MenuManager::getTutorialIds(int& id, int& textId) const
{
    id = tutorialId;
    textId = tutorialTextId;
    return id != -1 && textId != -1;
}

void MenuManager::setRepairCost(int cost)
{
    repairCost = cost;
}

int MenuManager::getRepairCost() const
{
    return repairCost;
}

bool MenuManager::areCheatsUnlocked() const
{
    return cheatsUnlocked && !StateMachine::s_isInMainMenu;
}

void MenuManager::allowCheatsUnlock(bool allow)
{
    cheatsUnlockAllowed = allow;
    s_currentSequenceId = 0;
}

bool MenuManager::isCheatsUnlockAllowed() const { return cheatsUnlockAllowed; }

int MenuManager::getPlaylist() const
{
    return Widgets::Volumes::s_playlist;
}

bool MenuManager::isClearingFocus() const { return clearingFocus; }

MyMenuFX* MenuManager::getMenuFX() { return menuFX; }

int MenuManager::getDepth() const { return menuFX->depth; }

int MenuManager::isInGameMenu() const
{
    return mapDepth;
}

int MenuManager::consumedCursors() const { return consumedCursorCount; }

void MenuManager::consumeCursor() { ++consumedCursorCount; }

int MenuManager::getCharAutoLineFeed()
{
    return 17;
}

int MenuManager::getTextId(eText slot) const
{
    if (static_cast<unsigned int>(slot) < TextCount)
        return textIds[slot];
    return -1;
}

const char* MenuManager::getText(eText slot) const
{
    if (static_cast<unsigned int>(slot) < TextCount)
        return texts[slot];
    return 0;
}

bool MenuManager::enableAsianFont(bool enabled)
{
    if (asianFont == enabled)
        return false;
    asianFont = enabled;
    return true;
}

void MenuManager::enableAnims(bool enable) { animsEnabled = enable; }

bool MenuManager::areAnimsEnabled() const { return animsEnabled; }

int fs_read_func(void* destination, int length, void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    return file->read(destination, length);
}

int fs_write_func(const void*, int, void*)
{
    return 0;
}

int fs_seek_func(int offset, void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    file->seek(offset, false);
    return file->getPos() == file->getSize() ? -1 : 0;
}

int fs_seek_to_end_func(void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    file->seek(file->getSize(), false);
    return -1;
}

int fs_tell_func(const void* handle)
{
    return static_cast<const glitch::io::IReadFile*>(handle)->getPos();
}

int fs_get_eof_func(void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    return file->getPos() == file->getSize();
}

int fs_close_func(void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    long position = file->getPos();
    long size = file->getSize();
    file->drop();
    return position == size ? -1 : 0;
}

bool MenuManager::hasTutorialActive() const
{
    return tutorialActive;
}

void MenuManager::resetHasTutorialActive()
{
    tutorialActive = false;
}

void MenuManager::hideChapterIntro()
{
    chapterIntroState = 2;
    menuFX->InvokeASCallback(chapterIntroTarget, hideChapterIntroMethod, 0, 0);
}

// In-place lower-casing through bionic's tolower table.
static inline int ToLower(int c)
{
    return ((unsigned int)c > 255) ? c : _tolower_tab_[c + 1];
}

char* StrToLower(char* text)
{
    const int length = strlen(text);
    for (int i = 0; i < length; ++i)
        text[i] = ToLower((signed char)text[i]);
    return text;
}

void MenuManager::formatMenuFXText(const char* name, const char* format, ...)
{
    va_list arguments;
    va_start(arguments, format);
    formatMenuFXText(menuFX->Find(name), format, arguments);
    va_end(arguments);
}

void MenuManager::setMenuFXText(const char* name, const char* text, bool html, bool resize)
{
    setMenuFXText(menuFX->Find(name), text, html, resize);
}

// Shows a text in its clip, or hides the clip when there is no text. height receives the height
// of the shown text. The cutscene dialog is moved up when it would leave the screen.
bool MenuManager::setText(eText slot, const char* text, int* height)
{
    if (static_cast<unsigned int>(slot) >= TextCount)
        return false;
    gameswf::character* clip = textClips[slot];
    if (!clip) {
        switch (slot) {
        case CarName:
            textClips[CarName] = menuFX->Find(carNameTextName);
            break;
        case Copyright:
            textClips[Copyright] = menuFX->Find(copyrightTextName);
            break;
        case CutsceneDialog:
            textClips[CutsceneDialog] = menuFX->Find(cutsceneDialogTextName);
            if (dialogY == -1) {
                gameswf::as_value y;
                textClips[CutsceneDialog]->get_member(gameswf::tu_string(yMember), &y);
                dialogY = static_cast<int>(y.to_number());
            }
            break;
        case CutsceneSkipButton:
            textClips[CutsceneSkipButton] = menuFX->Find(cutsceneSkipButtonTextName);
            break;
        case FailureEvent:
            textClips[FailureEvent] = menuFX->Find(failureEventTextName);
            break;
        case FailureCause:
            textClips[FailureCause] = menuFX->Find(failureCauseTextName);
            break;
        case FailureTouchScreen:
            textClips[FailureTouchScreen] = menuFX->Find(failureTouchScreenTextName);
            break;
        case LoadingTitle:
            textClips[LoadingTitle] = menuFX->Find(loadingTitleTextName);
            break;
        case LoadingPerc:
            textClips[LoadingPerc] = menuFX->Find(loadingPercTextName);
            break;
        case MissionObjective:
            textClips[MissionObjective] = menuFX->Find(missionObjectiveTextName);
            break;
        case NewMissionObjective:
            textClips[NewMissionObjective] = menuFX->Find(newMissionObjectiveTextName);
            break;
        case MissionCompleted:
            textClips[MissionCompleted] = menuFX->Find(missionCompletedTextName);
            break;
        case MissionTitle:
            textClips[MissionTitle] = menuFX->Find(missionTitleTextName);
            break;
        case RaceTimer:
            textClips[RaceTimer] = menuFX->Find(raceTimerTextName);
            break;
        case SplashTouchScreen:
            textClips[SplashTouchScreen] = menuFX->Find(splashTouchScreenTextName);
            break;
        case SplashMoreGames:
            textClips[SplashMoreGames] = menuFX->Find(splashMoreGamesTextName);
            break;
        case Timer:
            textClips[Timer] = menuFX->Find(timerTextName);
            break;
        case Warning:
            textClips[Warning] = menuFX->Find(warningTextName);
            break;
        case Disclaimer:
            textClips[Disclaimer] = menuFX->Find(disclaimerTextName);
            break;
        case RacePosition:
            textClips[RacePosition] = menuFX->Find(racePositionTextName);
            break;
        case ChrName1:
            textClips[ChrName1] = menuFX->Find(chrName1TextName);
            break;
        case ChrName2:
            textClips[ChrName2] = menuFX->Find(chrName2TextName);
            break;
        case LoadingCinema:
            textClips[LoadingCinema] = menuFX->Find(loadingCinemaTextName);
            break;
        default:
            return false;
        }
        clip = textClips[slot];
        if (!clip)
            return false;
    }

    if (!clip->get_visible() && text)
        ++transitionStep;
    else if (clip->get_visible() && !text)
        --transitionStep;
    textClips[slot]->set_visible(text != 0);
    texts[slot] = text;
    if (!text)
        return true;

    setMenuFXText(textClips[slot], text, true, false);
    gameswf::as_value value;
    const bool wantsHeight = height != 0;
    // An int, not a bool: only then does the compiler join both tests into one, as retail does.
    const int isDialog = slot == CutsceneDialog;
    if (height != 0 || isDialog) {
        textClips[slot]->get_member(gameswf::tu_string(textHeightMember), &value);
        int textHeight = static_cast<int>(value.to_number());
        if (wantsHeight)
            *height = textHeight;
        if (isDialog) {
            textHeight += 4;
            if (wantsHeight)
                *height = textHeight;
            int y = dialogY;
            if (textHeight > 320 - y)
                y = 314 - textHeight;
            value.set_double(y);
            textClips[slot]->set_member(gameswf::tu_string(yMember), value);
        }
    }
    return true;
}

bool MenuManager::setText(eText slot, int textId, int* arguments)
{
    if (static_cast<unsigned int>(slot) < TextCount && getTextId(slot) != textId) {
        const char* text = textId == -1 ? 0
            : Application::GetInstance()->GetStringManager()->getString(textId);
        if (setText(slot, text, arguments)) {
            textIds[slot] = textId;
            return true;
        }
        return false;
    }
    if (textId == -1) {
        setText(slot, static_cast<const char*>(0), arguments);
        return true;
    }
    return false;
}

void MenuManager::showDialogArrow()
{
    menuFX->SetVisible(dialogArrowName, true);
}

void MenuManager::hideDialogArrow()
{
    menuFX->SetVisible(dialogArrowName, false);
}

void MenuManager::hideTexts()
{
    menuFX->SetVisible(textsClipName, false);
}

void MenuManager::showTexts()
{
    menuFX->SetVisible(textsClipName, true);
}

// Reads the "textWidth" member of the chosen text clip and returns it as an
// int, or -1 when there is no clip. Retail builds it with -fstack-protector.
int MenuManager::getTextWidth(eText text) const
{
    gameswf::character* clip = textClips[text];
    if (!clip)
        return -1;
    gameswf::as_value value;
    clip->get_member(gameswf::tu_string(textWidthMember), &value);
    return static_cast<int>(value.to_number());
}

// Shows or hides the clip of the state on top of the menu stack.
void MenuManager::topSetVisible(bool visible)
{
    if (getDepth() > 0)
        menuFX->GetCurrentState()->getCharacter()->set_visible(visible);
}

class FileSystemBase {
public:
    static FileSystemBase* s_fileSystemBase;
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual const char* getResourcesPath();   // slot 3
};

// The glyph provider's option byte, reached through the movie root's player.
struct GlyphProviderView {
    unsigned char unknown0[8];
    bool option;                              // +8
};

struct GlyphContextView {
    unsigned char unknown0[12];
    GlyphProviderView* provider;              // +12
};

struct GlyphPlayerView {
    unsigned char unknown0[172];
    GlyphContextView* context;                // +172
};

struct RootPlayerView {
    unsigned char unknown0[200];
    gameswf::weak_ptr<GlyphPlayerView> player; // +200
};

static const char requestedFontFormat[]
    __attribute__((section(".rodata._ZL19requestedFontFormat"))) = "%s%s.ttf";
static const char fontAllName[]
    __attribute__((section(".rodata._ZL11fontAllName"))) = "fontall";
static const char fontAllPath[]
    __attribute__((section(".rodata._ZL11fontAllPath"))) = "./fontall.ttf";
static const char readBinaryMode[]
    __attribute__((section(".rodata._ZL14readBinaryMode"))) = "rb";
// Two names joined: the comma between them is missing in retail.
static const char documentsFontAllPath[]
    __attribute__((section(".rodata._ZL20documentsFontAllPath"))) = "../Documents/fontall.ttf" "../../Documents/fontall.ttf";
static const char fontFileFormat[]
    __attribute__((section(".rodata._ZL14fontFileFormat"))) = "%s%s";

// gameswf font callback. "fontall" is the first fontall.ttf that opens; every other name is
// the string manager's font in the resources folder.
bool get_fontfile(const char* name, bool, bool, char* destination, int)
{
    char lowerName[256];
    strcpy(lowerName, name);
    const char* resourcesPath = FileSystemBase::s_fileSystemBase->getResourcesPath();
    sprintf(destination, requestedFontFormat, resourcesPath, StrToLower(lowerName));
    RootPlayerView* root = reinterpret_cast<RootPlayerView*>(
        MenuManager::getInstance()->getMenuFX()->GetRoot());

    if (strcmp(name, fontAllName) == 0) {
        if (root)
            root->player.get_ptr()->context->provider->option = false;
        const char* fontAllPaths[] = {fontAllPath, documentsFontAllPath};
        for (int i = 0; i < 2; ++i) {
            FILE_* file = fopen(fontAllPaths[i], readBinaryMode);
            if (file) {
                fclose(file);
                strcpy(destination, fontAllPaths[i]);
                return true;
            }
        }
        return false;
    }

    if (root)
        root->player.get_ptr()->context->provider->option = true;
    sprintf(destination, fontFileFormat, resourcesPath,
            Application::GetInstance()->GetStringManager()->getFontName());
    return true;
}

const char* MenuManager::GetCurrentStateName() const
{
    if (!menuFX->GetCurrentState())
        return 0;
    return menuFX->GetCurrentState()->getName();
}

void MenuManager::UpdateLocalisationInt()
{
    menuFX->GetCurrentState()->UpdateLocalization();
}

bool MenuManager::isCurrentState(const char* name) const
{
    MenuState* state = menuFX->GetState(name);
    return state == menuFX->GetCurrentState();
}

void MenuManager::pop(bool silent)
{
    bool poppedMap = false;
    if (getDepth() > 0 && strcmp(menuFX->GetCurrentState()->getName(), menuMapStateName) == 0) {
        mapDepth = 0;
        DayTime::s_dayTime.paused = false;
        poppedMap = true;
    }

    transitionTimer = 0;
    if (getDepth() > 0)
        menuFX->PopMenu();
    if (getDepth() > 0)
        menuFX->GetCurrentState()->UpdateLocalization();

    if (poppedMap && !silent)
        SoundManager::getInstance()->fireAndForget(100, 0, false, 0);
}

void MenuManager::popTo(const char* name, bool popTarget, bool silent)
{
    while (getDepth() > 0 && strcmp(menuFX->GetCurrentState()->getName(), name) != 0)
        pop(silent);
    if (__builtin_expect(!popTarget, true))
        return;
    pop(silent);
}

void MenuManager::hideTutorial() { popTo(tutorialStateName, true, true); }

void MenuManager::closeTutorial()
{
    tutorialActive = false;
    hideTutorial();
}

// Closes the tutorial menu without its hide animation.
void MenuManager::forceCloseTutorial()
{
    MenuState::s_isAnimatedHide = false;
    hideTutorial();
    MenuState::s_isAnimatedHide = true;
}

// Miami plays sound 99 (or 97 at depth 0) when the push does not keep the
// current menu.
void MenuManager::push(const char* name, bool keep)
{
    if (!keep) {
        SoundManager* sound = SoundManager::getInstance();
        int id = 97;
        if (getDepth() > 0)
            id = 99;
        sound->fireAndForget(id, 0, false, 0);
    }
    menuFX->PushMenu(name);
    transitionPending = false;
    transitionTimer = 0;
    if (strcmp(name, menuMapStateName) == 0)
        mapDepth = getDepth();
    menuFX->GetCurrentState()->UpdateLocalization();
}

void MenuManager::showTutorial()
{
    tutorialActive = true;
    push(tutorialStateName, true);
}

void MenuManager::popAll(bool silent)
{
    while (menuFX->depth > 0)
        pop(true);
    if (!silent)
        SoundManager::getInstance()->fireAndForget(100, 0, false, 0);
}

void MenuManager::updateLocalization()
{
    Application::GetInstance();
    for (int index = 0; index < 35; ++index) {
        MenuWidget* widget = getWidgetByIndex(index);
        if (widget->IsVisible())
            widget->UpdateLocalization();
    }
    for (int index = 0; index < TextCount; ++index) {
        const eText slot = static_cast<eText>(index);
        const int previousId = textIds[index];
        setText(slot, -1, 0);
        setText(slot, previousId, 0);
    }
}

// Hides the clip of every hidden widget that has stopped on its last frame. Returns whether
// no widget is showing.
bool MenuManager::updateWidgetVisibility()
{
    bool allHidden = true;
    for (int index = 0; index < 35; ++index) {
        MenuWidget* widget = getWidgetByIndex(index);
        if (widget->IsVisible()) {
            allHidden = false;
        } else if (widget->character()->get_visible()) {
            if (widget->character()->get_play_state() == 1)
                widget->character()->set_visible(false);
            else
                allHidden = false;
        }
    }
    return allHidden;
}

// Miami enables RenderFX text buffering, skips drawing while a pending
// transition flag is set, uses orientation mode 3 and does not call glFlush
// after the map pass.
void MenuManager::draw(const StateMachine*)
{
    if (transitionPending && transitionStep == 0 && chapter == 0)
        return;
    menuFX->SetTextBufferingEnabled(true);
    Application* application = Application::GetInstance();
    if (mapDepth != 0) {
        application->GetDevice()->getVideoDriver()->beginScene2D();
        Map::getInstance()->draw();
        MenuState* state = menuFX->GetState(menuMapStateName);
        if (getDepth() == state->GetDepth())
            _drawMap();
        application->GetDevice()->getVideoDriver()->endScene2D();
    }
    menuFX->SetOrientation(static_cast<gameswf::orientation_mode>(3));
    const ViewportRect& widthViewport = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort();
    const int width = widthViewport.right - widthViewport.left;
    const ViewportRect& heightViewport = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort();
    const int height = heightViewport.bottom - heightViewport.top;
    menuFX->SetViewport(0, 0, width, height);
    menuFX->Render();
}

inline MenuManager::OwnedBuffer::OwnedBuffer()
    : data(0), unknown4(0), unknown8(0)
{
}

inline RenderFX::Cursor::Cursor()
{
    y = 0.0f;
    x = 0.0f;
    z = 0.0f;
    pressed = 0;
}

MenuManager::MenuManager()
    : unknown4(0), unknown8(0), unknown12(0), unknown16(0), unknown20(0), unknown24(0),
      unknown40(5e-1f), unknown44(0), unknown48(0), unknown52(0), unknown56(0),
      mapMode(0), unknown64(1e-2f), mapDepth(0), tutorialId(-1), tutorialTextId(-1),
      repairCost(0), touchCount(0), menuFX(0), transitionTimer(0), transitionPending(false),
      clearingFocus(false), transitionStep(23), asianFont(false), animsEnabled(true),
      cheatsUnlocked(true), cheatsUnlockAllowed(true), tutorialActive(false),
      consumedCursorCount(0), dialogY(-1), unknown500(false), unknown504(false),
      chapter(0)
{
    memset(textClips, 0, sizeof(textClips));
    memset(textIds, -2, sizeof(textIds));
    memset(texts, 0, sizeof(texts));
    memset(touchIds, -1, sizeof(touchIds));
}

MenuManager::~MenuManager() {}

MenuManager* MenuManager::getInstance()
{
    static MenuManager mgr;
    return &mgr;
}

void MenuManager::switchTo(const char* name, bool silent)
{
    if (getDepth() <= 0 && !silent)
        SoundManager::getInstance()->fireAndForget(SOUND_MENU_SWITCH, 0, false, 0);
    Widgets::Arrows* arrows =
        static_cast<Widgets::Arrows*>(MenuManager::getInstance()->getWidgetByIndex(WIDGET_ARROWS));
    if (arrows)
        arrows->ResetCurrentPage();
    menuFX->SwitchMenu(name);
    transitionPending = false;
    transitionTimer = 0;
    if (strcmp(name, menuMapStateName) == 0)
        mapDepth = getDepth();
    menuFX->GetCurrentState()->UpdateLocalization();
}

void FlushTextCallback(gameswf::render_state&, void* user)
{
    static_cast<gameswf::root*>(user)->flush_buffered_text();
}

void MyMenuFX::ClearFocus() { SetFocus(0, 0); }

void MenuManager::clearFocus()
{
    clearingFocus = true;
    menuFX->ClearFocus();
    clearingFocus = false;
}

static const char emptyText[]
    __attribute__((section(".rodata._ZL9emptyText"))) = "";
static const char glyphPathFormat[]
    __attribute__((section(".rodata._ZL15glyphPathFormat"))) = "./%s.%s.%s.glyph";

void MenuManager::preloadGlyphs(bool clearFonts)
{
    const char* language = StringManager::LANGUAGES[Application::GetInstance()->stringManager->language];
    if (clearFonts)
        RenderFX::ClearFonts(0);
    if (asianFont)
        return;

    RenderFX* fx = menuFX;
    gameswf::array<gameswf::character*>* characters = &fx->FindCharacters(
        MenuManager::getInstance()->getMenuFX()->GetRoot()->movie, 0, 0);
    for (int i = 0; i < characters->size(); ++i) {
        if ((*characters)[i]->is(32))
            setMenuFXText((*characters)[i], emptyText, false, false);
    }

    char path[256];
    char contents[1028];
    for (int index = 0; index < 14; ++index) {
        const GlyphOptimizerEntry* entry = &s_GlypOptimizerData[index];
        sprintf(path, glyphPathFormat, entry->name, language, entry->suffix);
        bool found = true;
        glitch::io::IGlyphFile* file =
            glitch::io::CGlfFileSystem::open(path, static_cast<glf::ios::openflag>(0x801), &found);
        if (file) {
            const int size = file->getSize();
            file->read(contents, size);
            contents[size] = 0;
            setMenuFXText(entry->field, contents, false, false);
        }
    }
    menuFX->PreloadGlyphs(0);
    for (int i = 0; i < 23; ++i)
        setText(static_cast<eText>(i), -1, 0);
}

void MenuManager::freeTexture(const char* name)
{
    int count = s_textures.size();
    for (int index = 0; index < count; ++index) {
        if (strstr(s_textures[index]->getName(), name)) {
            GetTextureManager()->removeTexture(s_textures[index]);
            --count;
            s_textures[index] = s_textures[count];
            --index;
        }
    }
}

bool isChapterTexture(const char* name);
void chapterIntroEndCallback(const gameswf::fn_call&);

// The SWF loads its textures through this. Before a chapter is chosen its chapter textures
// get the empty placeholder, which is not kept in the list.
glitch::video::ITexture* SwfTextureLoader(const char* name, int, int)
{
    TexturePtr texture;
    if (isChapterTexture(name) && MenuManager::getInstance()->chapter == 0) {
        texture = GetTextureManager()->getTexture(emptyTexturePath, 0);
        return texture.get();
    }
    texture = GetTextureManager()->getTexture(name, 0);
    if (texture)
        s_textures.push_back(texture);
    return texture.get();
}

// Reproduces the retail clone of IVideoDriver::setMaterial(material, 0): set the material with
// its current technique and no attribute map.
static __attribute__((noinline)) void setDriverMaterial(VideoDriver* driver, const MaterialPtr& material)
{
    driver->setMaterial(material, material ? material->getTechnique() : 0xff, 0);
}

// Blinks the splash texture near the corner of the screen, 16 frames on and 16 frames off.
void MenuManager::drawLowMemory()
{
    using glitch::core::rect;
    using glitch::video::SColor;

    VideoDriver* driver = Application::GetInstance()->GetDevice()->getVideoDriver();
    glitch::video::C2DDriver* driver2D = Application::GetInstance()->GetDevice()->get2DDriver();
    static MaterialPtr gLowMemoryMat;
    static int gTimer;

    if (!gLowMemoryMat)
        gLowMemoryMat = GS3DStuff::CreateMaterial(splashTexturePath, glitch::video::EMT_TYPE_11);
    if ((gTimer & 16) == 0) {
        TexturePtr texture = driver->getTextureManager()->getTexture(splashTexturePath, 0);
        if (!texture || !gLowMemoryMat)
            return;
        driver->setTransform(glitch::video::ETS_WORLD, glitch::core::CMatrix4<float>());
        const rect<int> source(0, 0, texture->getSize().Width, texture->getSize().Height);
        const rect<int> destination(16, 16, 32, 32);
        const SColor colors[4] = {
            SColor(255, 0, 0, 0), SColor(255, 0, 0, 0), SColor(255, 0, 0, 0), SColor(255, 255, 255, 255),
        };
        setDriverMaterial(driver, gLowMemoryMat);
        driver2D->draw2DRectangle(destination, source, colors, 0);
        setDriverMaterial(driver, MaterialPtr());
    }
    ++gTimer;
}

void MenuManager::tearDown()
{
    if (s_CarRentalData) {
        for (int index = 0; s_CarRentalData[index]; ++index) {
            delete[] s_CarRentalData[index]->name;
            delete s_CarRentalData[index];
        }
        SafeDeleteArray(s_CarRentalData);
    }
    for (int index = 0; index < s_chapterTexturesCount; ++index) {
        SafeDeleteArray(s_chapterTexturesNames[index]);
        if (s_chapterTextures[index])
            GetTextureManager()->removeTexture(s_chapterTextures[index]);
    }
    SafeDeleteArray(s_chapterTextures);
    SafeDeleteArray(s_chapterTexturesNames);

    menuFX->ClearStates();
    for (int index = 0; index < widgets.size(); ++index)
        delete widgets.m_buffer[index];
    widgets.resize(0);
    delete menuFX;
    menuFX = 0;
    RenderFX::Finalize();

    for (int index = 0; index < s_textures.size(); ++index)
        GetTextureManager()->removeTexture(s_textures[index]);
    s_textures.clear();
    cleanupMap();
}

// Loads the rental table and the chapter texture names, starts RenderFX with the menu file
// and creates every widget and menu state.
void MenuManager::setup()
{
    ResStream rentalFile(rentalFilePath, 1);
    DataStream rentals(rentalFile, DataStream::LittleEndian);
    s_CarRentalDataCount = rentals.ReadInt();
    if (s_CarRentalDataCount > 0) {
        s_CarRentalData = new (menuManagerSourcePath, 415, 2) Structs::CarRental*[s_CarRentalDataCount + 1];
        memset(s_CarRentalData, 0, (s_CarRentalDataCount + 1) * sizeof(Structs::CarRental*));
        for (int index = 0; index < s_CarRentalDataCount; ++index) {
            Structs::CarRental* rental = new (menuManagerSourcePath, 419, 1) Structs::CarRental();
            rental->Read(rentals);
            s_CarRentalData[index] = rental;
        }
    }

    ResStream textureFile(chapterTexturesPath, 1);
    DataStream textures(textureFile, DataStream::LittleEndian);
    s_chapterTexturesCount = textures.ReadInt();
    s_chapterTexturesNames = new (menuManagerSourcePath, 428, 2) const char*[s_chapterTexturesCount];
    s_chapterTextures = new (menuManagerSourcePath, 429, 2) glitch::video::ITexture*[s_chapterTexturesCount];
    for (int index = 0; index < s_chapterTexturesCount; ++index) {
        s_chapterTexturesNames[index] = textures.ReadAndAllocateString();
        s_chapterTextures[index] = 0;
    }
    textures.Close();
    textureFile.Close();

    unknown44 = CHudManager::s_hudManager->miniMap->unknown44;
    for (int index = 0; index < 4; ++index) {
        cursors[index].y = -1.0f;
        cursors[index].x = -1.0f;
        cursors[index].pressed = 0;
    }

    RenderFX::InitializationParameters parameters;
    parameters.driver = Application::GetInstance()->GetDevice()->getVideoDriver();
    parameters.outlineHeight = 512;
    parameters.bitmapWidth = 512;
    parameters.glyphOption = true;
    parameters.textureLoader = SwfTextureLoader;
    RenderFX::Initialize(parameters);

    menuFX = new (menuManagerSourcePath, 459, 1) MyMenuFX();
    menuFX->Load(newMenuPath, 0);
    menuFX->SetInputBehavior(0x84);

    widgets.resize(35);
    widgets.m_buffer[0] = new (menuManagerSourcePath, 467, 1) Widgets::MainMenu();
    widgets.m_buffer[1] = new (menuManagerSourcePath, 468, 1) Widgets::IGMenu();
    widgets.m_buffer[2] = new (menuManagerSourcePath, 469, 1) Widgets::Objective();
    widgets.m_buffer[3] = new (menuManagerSourcePath, 470, 1) Widgets::Shop();
    widgets.m_buffer[4] = new (menuManagerSourcePath, 471, 1) Widgets::MapLegend();
    widgets.m_buffer[5] = new (menuManagerSourcePath, 472, 1) Widgets::Corruption();
    widgets.m_buffer[6] = new (menuManagerSourcePath, 473, 1) Widgets::Mission();
    widgets.m_buffer[7] = new (menuManagerSourcePath, 474, 1) Widgets::Volumes();
    widgets.m_buffer[8] = new (menuManagerSourcePath, 475, 1) Widgets::Controls();
    widgets.m_buffer[9] = new (menuManagerSourcePath, 476, 1) Widgets::Language();
    widgets.m_buffer[10] = new (menuManagerSourcePath, 477, 1) Widgets::Achievement();
    widgets.m_buffer[11] = new (menuManagerSourcePath, 478, 1) Widgets::Achievements();
    widgets.m_buffer[12] = new (menuManagerSourcePath, 479, 1) Widgets::Statistics();
    widgets.m_buffer[13] = new (menuManagerSourcePath, 480, 1) Widgets::Help();
    widgets.m_buffer[14] = new (menuManagerSourcePath, 481, 1) Widgets::About();
    widgets.m_buffer[15] = new (menuManagerSourcePath, 482, 1) Widgets::Title();
    widgets.m_buffer[16] = new (menuManagerSourcePath, 483, 1) Widgets::Money();
    widgets.m_buffer[17] = new (menuManagerSourcePath, 484, 1) Widgets::ContentBox();
    widgets.m_buffer[18] = new (menuManagerSourcePath, 485, 1) Widgets::Arrows();
    widgets.m_buffer[19] = new (menuManagerSourcePath, 486, 1) Widgets::BackgroundInGame();
    widgets.m_buffer[32] = new (menuManagerSourcePath, 487, 1) Widgets::BlackTopBar();
    widgets.m_buffer[20] = new (menuManagerSourcePath, 488, 1) Widgets::BackgroundMainMenu();
    widgets.m_buffer[21] = new (menuManagerSourcePath, 489, 1) Widgets::Confirm(confirmWidgetName);
    widgets.m_buffer[22] = new (menuManagerSourcePath, 490, 1) MenuWidget(carRepairWidgetName);
    widgets.m_buffer[23] = new (menuManagerSourcePath, 491, 1) Widgets::Tutorial(tutorialWidgetName);
    widgets.m_buffer[24] = new (menuManagerSourcePath, 492, 1) Widgets::BlockingTutorial();
    widgets.m_buffer[26] = new (menuManagerSourcePath, 493, 1) MenuWidget(splashKoreanWidgetName);
    widgets.m_buffer[27] = new (menuManagerSourcePath, 494, 1) MenuWidget(splashJapaneseWidgetName);
    widgets.m_buffer[25] = new (menuManagerSourcePath, 495, 1) MenuWidget(splashWidgetName);
    widgets.m_buffer[31] = new (menuManagerSourcePath, 496, 1) MenuWidget(retroEffectWidgetName);
    widgets.m_buffer[28] = new (menuManagerSourcePath, 497, 1) Widgets::GameSetting();
    widgets.m_buffer[29] = new (menuManagerSourcePath, 498, 1) Widgets::BlackBox();
    widgets.m_buffer[30] = new (menuManagerSourcePath, 499, 1) Widgets::ConfirmPayment();
    widgets.m_buffer[33] = new (menuManagerSourcePath, 501, 1) Widgets::DemoBuy();
    widgets.m_buffer[34] = new (menuManagerSourcePath, 502, 1) Widgets::BackgroundDemoBuy();

    menuFX->RegisterState(new (menuManagerSourcePath, 506, 1) Menus::MainMenu(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 508, 1) Menus::Map(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 510, 1) Menus::ServiceMissions(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 511, 1) Menus::ServiceWeaponShop(weaponShopStateName), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 512, 1) Menus::ServiceCarRental(carRentalStateName), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 513, 1) Menus::ServiceCorruption(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 515, 1) Menus::OptionVolumes(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 516, 1) Menus::OptionControls(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 517, 1) Menus::OptionLanguage(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 518, 1) Menus::OptionGameSettings(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 520, 1) Menus::InfoHelp(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 521, 1) Menus::InfoAbout(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 522, 1) Menus::InfoAchievements(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 523, 1) Menus::InfoStatistics(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 524, 1) Menus::Confirm(confirmStateName), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 525, 1) Menus::Achievement(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 526, 1) Menus::BlockingTutorial(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 527, 1) Menus::Tutorial(tutorialStateName), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 528, 1) Menus::InGameWeaponShop(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 529, 1) Menus::InGameCarRental(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 530, 1) Menus::CarRepair(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 531, 1) Menus::CopBribe(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 532, 1) Menus::Minisave(), unusedStateName);
    menuFX->RegisterState(new (menuManagerSourcePath, 533, 1) Menus::Splash(), unusedStateName);

    for (int index = 0; index < TextCount; ++index)
        setText(static_cast<eText>(index), -1, 0);

    RenderFX* renderFX = menuFX;
    gameswf::array<gameswf::character*>& flushTexts =
        renderFX->FindCharacters(renderFX->GetFlashRoot(), flushTextName, 0);
    for (int index = 0; index < flushTexts.size(); ++index)
        menuFX->RegisterDisplayCallback(flushTexts[index], FlushTextCallback, menuFX->GetRoot());
    hideDialogArrow();
    gameswf::register_as_native_function(chapterIntroEndName, chapterIntroEndCallback);
    MenuManager::getInstance()->chapterIntroState = 3;
}

// Loads the texture of the current chapter over its placeholder in the SWF, or puts
// the placeholder back and frees every chapter texture.
void MenuManager::swapTexture(bool restore)
{
    if (restore) {
        TexturePtr emptyTexture = Application::GetInstance()->GetDevice()->getVideoDriver()->getTextureManager()->getTexture(emptyTexturePath, 0);
        glitch::video::ITexture* texture = emptyTexture.get();
        if (texture) {
            for (int index = 0; index < s_chapterTexturesCount; ++index) {
                menuFX->ReplaceTexture(s_chapterTexturesNames[index], texture);
                if (s_chapterTextures[index]) {
                    GetTextureManager()->removeTexture(s_chapterTextures[index]);
                    s_chapterTextures[index] = 0;
                }
            }
        }
        chapter = 0;
    } else {
        glitch::video::ITexture* texture = Application::GetInstance()->GetDevice()->getVideoDriver()->getTextureManager()->getTexture(
            s_chapterTexturesNames[chapter - 1], 0).get();
        menuFX->ReplaceTexture(s_chapterTexturesNames[chapter - 1], texture);
        s_chapterTextures[chapter - 1] = texture;
        if (chapter == 2 && part > 3) {
            texture = Application::GetInstance()->GetDevice()->getVideoDriver()->getTextureManager()->getTexture(
                chapterTwoTexturePath, 0).get();
            menuFX->ReplaceTexture(chapterTwoTexturePath, texture);
            s_chapterTextures[0] = texture;
        }
    }
}

// Passes the chapter numbers and two localized lines to the SWF
// "_root.showChapterIntro" callback, after switching to the chapter texture
// and setting bIsInCutScene.
void MenuManager::showChapterIntro(int chapter, int part, int count, int titleId, int subtitleId, int style)
{
    gameswf::as_value args[6];
    args[0] = gameswf::as_value(chapter);
    args[1] = gameswf::as_value(part);
    args[2] = gameswf::as_value(count);
    args[3] = gameswf::as_value(Application::GetInstance()->GetStringManager()->getString(titleId));
    args[4] = gameswf::as_value(Application::GetInstance()->GetStringManager()->getString(subtitleId));
    args[5] = gameswf::as_value(style);
    this->chapter = chapter;
    this->part = part;
    bIsInCutScene = true;
    swapTexture(false);
    menuFX->InvokeASCallback(chapterIntroTarget, chapterIntroMethod, args, 6);
    chapterIntroState = 0;
}

// chapterIntroEndCallback advances the chapter-intro state: 0 -> 1, 1 -> 2,
// 2 -> 3 (and swaps the intro texture back).
void chapterIntroEndCallback(const gameswf::fn_call&)
{
    if (MenuManager::getInstance()->chapterIntroState == 2) {
        MenuManager::getInstance()->chapterIntroState = 3;
        MenuManager::getInstance()->swapTexture(true);
    } else if (MenuManager::getInstance()->chapterIntroState == 1) {
        MenuManager::getInstance()->chapterIntroState = 2;
    } else {
        MenuManager::getInstance()->chapterIntroState = 1;
    }
}

// Opens a glitch CGlfReadFile on the name; the mode argument is unused. The
// allocation is tagged with MenuManager.cpp's path and line 1436.
glitch::io::CGlfReadFile* fs_open_func(const char* name, const char*)
{
    return new (menuManagerSourcePath, 1436, 1)
        glitch::io::CGlfReadFile(name);
}

// GCC emits functions that call other units in reverse source order, and an anchored static
// takes its place in .bss when the first function that uses it is emitted. These five stand
// last, in reverse, so that .bss starts with their statics in retail order.
MenuState* MenuManager::getState(const char* name) const { return menuFX->GetState(name); }

// It has to be in this file: it is the only function that places s_cheatActivationZonesReference
// at its retail offset in .bss.
void MenuManager::update(StateMachine* machine)
{
    if (s_screenWidth != Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getWidth()
        || s_screenHeight != Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getHeight()) {
        if (Map::getGMapInstance()) {
            initMap();
            s_screenWidth = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getWidth();
            s_screenHeight = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getHeight();
        }
    }

    consumedCursorCount = 0;
    if (getDepth() > 0) {
        transitionTimer += machine->getTimeStamp();
        TouchScreenBase* touch = TouchScreenBase::s_touchScreenBase;
        for (int i = 0; i < touchCount; ++i)
            cursors[i].pressed = 0;

        long ids[MAX_TOUCHES];
        unsigned int count = touch->getTouchIDList(ids, MAX_TOUCHES);
        if (isCheatsUnlockAllowed() && !cheatsUnlocked && count != 0) {
            const float width = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getWidth();
            const float height = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getHeight();
            const float scaleX = width / 480.0f;
            const float scaleY = height / 320.0f;
            for (int i = 0; i < 2; ++i) {
                const TouchRegion zone = s_cheatActivationZonesReference[i];
                s_cheatActivationZones[i].left = zone.left * scaleX;
                s_cheatActivationZones[i].top = zone.top * scaleY;
                s_cheatActivationZones[i].right = zone.right * scaleX;
                s_cheatActivationZones[i].bottom = zone.bottom * scaleY;
            }
            if (touch->isRegionPressed(s_cheatActivationZones[s_cheatActivationSequence[s_currentSequenceId]])) {
                ++s_currentSequenceId;
                cheatsUnlocked = s_currentSequenceId == CHEAT_SEQUENCE_LENGTH;
                touch->clear();
                count = touch->getTouchIDList(ids, MAX_TOUCHES);
                if (cheatsUnlocked) {
                    Menus::OptionGameSettings* state =
                        static_cast<Menus::OptionGameSettings*>(getState(optionGameSettingsStateName));
                    if (getDepth() == state->GetDepth())
                        state->Refresh();
                    SoundManager::getInstance()->fireAndForget(SOUND_CHEATS_UNLOCKED, 0, false, 0);
                }
            } else {
                s_currentSequenceId = 0;
            }
        }

        for (unsigned int i = 0; i < count; ++i) {
            int slot;
            for (slot = 0; slot < getTouchCount(); ++slot) {
                if (touchIds[slot] == -1 || touchIds[slot] == ids[i])
                    break;
            }
            if (slot < 4) {
                if (touchIds[slot] == -1) {
                    ++touchCount;
                    touchIds[slot] = ids[i];
                }
                const TouchPoint* point = touch->getTouchPoint(touchIds[slot]);
                cursors[slot].pressed = 1;
                cursors[slot].x = point->x;
                cursors[slot].y = point->y;
                if (s_swipeLastPosition == -1) {
                    ++s_swipeCycles;
                    s_swipeLastPosition = point->x;
                    s_swipeLastPositionY = point->y;
                } else {
                    ++s_swipeCycles;
                    s_swipeDistance += point->x - s_swipeLastPosition;
                    s_swipeDistanceY += point->y - s_swipeLastPositionY;
                    s_swipeLastPosition = point->x;
                    s_swipeLastPositionY = point->y;
                }
            }
        }

        // Retail keeps only the two calls; the sizes are unused.
        const int width = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getWidth();
        const int height = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getHeight();
        if (count == 0) {
            if (s_swipeAction)
                s_swipeAction = false;
            if (s_swipeCycles > 0 && s_swipeCycles < 30
                && (s_swipeDistance < -40 || s_swipeDistance > 40)
                && (s_swipeDistanceY > -60 && s_swipeDistanceY < 60)) {
                Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(getWidgetByIndex(WIDGET_ARROWS));
                if (arrows->GetListener()) {
                    s_swipeAction = true;
                    if (s_swipeDistance > 0)
                        arrows->SetCurrentPage(true);
                    else
                        arrows->SetCurrentPage(false);
                    arrows->UpdateLocalization();
                    arrows->GetListener()->Notify(arrows, 1);
                }
            }
            resetSwipe();
        } else if (count > 1) {
            if (s_swipeAction)
                s_swipeAction = false;
            resetSwipe();
        }

        if (!s_waitForRelease) {
            for (int i = 0; i < touchCount; ++i) {
                menuFX->UpdateCursor(cursors[i], i);
                if (s_waitForRelease)
                    gTempCursorID = i;
            }
        } else {
            menuFX->UpdateCursor(cursors[gTempCursorID], gTempCursorID);
            if (s_canRelease) {
                s_waitForRelease = false;
                s_canRelease = false;
                gTempCursorID = -1;
            }
        }

        if (touchCount > 0) {
            int i = 0;
            do {
                if (cursors[i].pressed == 0) {
                    if (i < gTempCursorID)
                        --gTempCursorID;
                    cursors[i] = cursors[touchCount - 1];
                    touchIds[i] = touchIds[touchCount - 1];
                    touchIds[touchCount - 1] = -1;
                    --touchCount;
                    --i;
                }
            } while (++i < touchCount);
        }

        MenuWidget* tutorial = getWidgetByIndex(WIDGET_TUTORIAL);
        if (consumedCursorCount == 0 && tutorial->IsVisible()
            && static_cast<Widgets::Tutorial*>(tutorial)->IsCursorPressed())
            consumeCursor();
    }

    if (!transitionPending)
        transitionPending = updateWidgetVisibility();
    if (!transitionPending || transitionStep != 0 || chapter != 0)
        menuFX->Update(static_cast<int>(machine->getTimeStamp()), false);
}

// The linker merges formatMenuFXText's "</font>" into the end of the format string here, so
// both are plain literals and not named arrays.
void MenuManager::setMenuFXText(gameswf::character* character, const char* text, bool html, bool resize)
{
    static char buffer[1024];
    if (asianFont && resize) {
        sprintf(buffer, "<font size=\"90%%\">%s</font>", text);
        menuFX->SetText(character, buffer, html);
    } else {
        menuFX->SetText(character, text, html);
    }
}

void MenuManager::formatMenuFXText(gameswf::character* character, const char* format, ...)
{
    static char buffer[1024];
    va_list args;
    va_start(args, format);
    if (asianFont) {
        buffer[0] = 0;
        strcat(buffer, menuFXSmallFontOpen);
        strcat(buffer, format);
        strcat(buffer, "</font>");
        menuFX->FormatHTML(character, buffer, args);
    } else {
        menuFX->FormatText(character, format, args);
    }
    va_end(args);
}

bool isChapterTexture(const char* name)
{
    for (int i = 0; i < s_chapterTexturesCount; ++i) {
        if (strcmp(name, s_chapterTexturesNames[i]) == 0)
            return true;
    }
    return false;
}

// Fonts whose glyphs are cached ahead of use: font set, size and the text that shows them.
// The two tables name their sections like the strings above. The number of named sections also
// decides where GCC puts the unit's constants, so a shared section changes the code.
static const char glyphFontInit[]
    __attribute__((section(".rodata._ZL13glyphFontInit"))) = "init";
static const char glyphSizeDefault[]
    __attribute__((section(".rodata._ZL16glyphSizeDefault"))) = "default";
static const char glyphFontMenu[]
    __attribute__((section(".rodata._ZL13glyphFontMenu"))) = "menu";
static const char glyphSizeButton[]
    __attribute__((section(".rodata._ZL15glyphSizeButton"))) = "button";
static const char glyphMainMenuButton[]
    __attribute__((section(".rodata._ZL19glyphMainMenuButton"))) = "widgetMainMenu.btnMain0.text";
static const char glyphSizeLabelMedium[]
    __attribute__((section(".rodata._ZL20glyphSizeLabelMedium"))) = "labelmedium";
static const char glyphMissionMessage[]
    __attribute__((section(".rodata._ZL19glyphMissionMessage"))) = "widgetMission.txtMessage";
static const char glyphSizeLabelSmall[]
    __attribute__((section(".rodata._ZL19glyphSizeLabelSmall"))) = "labelsmall";
static const char glyphMissionLocationTitle[]
    __attribute__((section(".rodata._ZL25glyphMissionLocationTitle"))) = "widgetMission.txtLocationTitle";
static const char glyphSizeLabelTiny[]
    __attribute__((section(".rodata._ZL18glyphSizeLabelTiny"))) = "labeltiny";
static const char glyphMapLegend[]
    __attribute__((section(".rodata._ZL14glyphMapLegend"))) = "widgetMapLegend.group.txt0";
static const char glyphIGMenuTitle[]
    __attribute__((section(".rodata._ZL16glyphIGMenuTitle"))) = "widgetIGMenu.txtTitle.text";
static const char glyphFontGlobal[]
    __attribute__((section(".rodata._ZL15glyphFontGlobal"))) = "global";
static const char glyphSizeCarName[]
    __attribute__((section(".rodata._ZL16glyphSizeCarName"))) = "carname";
static const char glyphSizeDialog[]
    __attribute__((section(".rodata._ZL15glyphSizeDialog"))) = "dialog";
static const char glyphSizeLabelBig[]
    __attribute__((section(".rodata._ZL17glyphSizeLabelBig"))) = "labelbig";
static const char glyphSizeTutorialContent[]
    __attribute__((section(".rodata._ZL24glyphSizeTutorialContent"))) = "tutorialcontent";
static const char glyphTutorialContent[]
    __attribute__((section(".rodata._ZL20glyphTutorialContent"))) = "widgetTutorial.group.btnScroll.txtContent";
static const char glyphSizeTutorialTitle[]
    __attribute__((section(".rodata._ZL22glyphSizeTutorialTitle"))) = "tutorialtitle";
static const char glyphTutorialTitle[]
    __attribute__((section(".rodata._ZL18glyphTutorialTitle"))) = "widgetTutorial.group.txtTitle";
// Retail pools this one with the tail of another file's "sub_title".
static const char glyphSizeTitle[]
    __attribute__((section(".rodata._ZL14glyphSizeTitle"))) = "title";

const GlyphOptimizerEntry MenuManager::s_GlypOptimizerData[14]
    __attribute__((section(".data.rel.ro.local._ZN11MenuManager19s_GlypOptimizerDataE"))) = {
    { glyphFontInit, glyphSizeDefault, loadingPercTextName },
    { glyphFontMenu, glyphSizeButton, glyphMainMenuButton },
    { glyphFontMenu, glyphSizeLabelMedium, glyphMissionMessage },
    { glyphFontMenu, glyphSizeLabelSmall, glyphMissionLocationTitle },
    { glyphFontMenu, glyphSizeLabelTiny, glyphMapLegend },
    { glyphFontMenu, glyphSizeTitle, glyphIGMenuTitle },
    { glyphFontGlobal, glyphSizeCarName, carNameTextName },
    { glyphFontGlobal, glyphSizeDialog, cutsceneDialogTextName },
    { glyphFontGlobal, glyphSizeLabelBig, missionCompletedTextName },
    { glyphFontGlobal, glyphSizeLabelMedium, failureCauseTextName },
    { glyphFontGlobal, glyphSizeLabelSmall, timerTextName },
    { glyphFontGlobal, glyphSizeLabelTiny, copyrightTextName },
    { glyphFontGlobal, glyphSizeTutorialContent, glyphTutorialContent },
    { glyphFontGlobal, glyphSizeTutorialTitle, glyphTutorialTitle },
};

// The weapon shop's offers, in menu order. The frame names the picture of the item.
static const char weaponFrameHealth[]
    __attribute__((section(".rodata._ZL17weaponFrameHealth"))) = "health";
static const char weaponFrameVest[]
    __attribute__((section(".rodata._ZL15weaponFrameVest"))) = "vest";
static const char weaponFrameBat[]
    __attribute__((section(".rodata._ZL14weaponFrameBat"))) = "bat";
static const char weaponFrameCocktail[]
    __attribute__((section(".rodata._ZL19weaponFrameCocktail"))) = "cocktail";
static const char weaponFrameGrenade[]
    __attribute__((section(".rodata._ZL18weaponFrameGrenade"))) = "grenade";
static const char weaponFrameBeretta[]
    __attribute__((section(".rodata._ZL18weaponFrameBeretta"))) = "beretta";
static const char weaponFrameUzi[]
    __attribute__((section(".rodata._ZL14weaponFrameUzi"))) = "uzi";
static const char weaponFrameShotgun[]
    __attribute__((section(".rodata._ZL18weaponFrameShotgun"))) = "shotgun";
static const char weaponFrameAk47[]
    __attribute__((section(".rodata._ZL15weaponFrameAk47"))) = "ak47";
static const char weaponFrameSniper[]
    __attribute__((section(".rodata._ZL17weaponFrameSniper"))) = "sniper";
static const char weaponFrameFlamethrower[]
    __attribute__((section(".rodata._ZL23weaponFrameFlamethrower"))) = "flamethrower";
static const char weaponFrameRpg[]
    __attribute__((section(".rodata._ZL14weaponFrameRpg"))) = "rpg";

const WeaponShopEntry MenuManager::s_WeaponShopData[12]
    __attribute__((section(".data.rel.ro.local._ZN11MenuManager16s_WeaponShopDataE"))) = {
    { 100, 2 << 16 | ShopItemHealth, 0x304b, weaponFrameHealth, false },
    { 200, 1 << 16 | ShopItemHealth, 0x304c, weaponFrameVest, false },
    { 50, 2 << 16 | ShopItemWeapon, 0x304d, weaponFrameBat, false },
    { 120, 13 << 16 | ShopItemWeapon, 0x304f, weaponFrameCocktail, false },
    { 300, 12 << 16 | ShopItemWeapon, 0x3050, weaponFrameGrenade, false },
    { 250, 3 << 16 | ShopItemWeapon, 0x3045, weaponFrameBeretta, false },
    { 750, 7 << 16 | ShopItemWeapon, 0x3046, weaponFrameUzi, false },
    { 1000, 6 << 16 | ShopItemWeapon, 0x3047, weaponFrameShotgun, false },
    { 1500, 9 << 16 | ShopItemWeapon, 0x3048, weaponFrameAk47, true },
    { 2500, 14 << 16 | ShopItemWeapon, 0x3049, weaponFrameSniper, true },
    { 2000, 10 << 16 | ShopItemWeapon, 0x304e, weaponFrameFlamethrower, true },
    { 5000, 11 << 16 | ShopItemWeapon, 0x304a, weaponFrameRpg, true },
};
