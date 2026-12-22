// Adapted from WCH menufx.cpp at commit 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.
// Miami moves the character fields: parent weak proxy +60, parent +64,
// name (tu_string) +68. FindCharacters takes the root character.
extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
extern "C" char* strcat(char* destination, const char* source);

namespace swf {
enum MemHint { DefaultMemHint = 0 };
}
void* operator new(unsigned int size, swf::MemHint hint);

namespace gameswf {
void free_internal(void* pointer, unsigned int size);
class character;

class tu_string {
public:
    int length() const
    {
        if (m_local[0] == -1)
            return m_heapSize - 1;
        return m_local[0] - 1;
    }
    const char* c_str() const
    {
        if (m_local[0] == -1)
            return m_heapBuffer;
        return reinterpret_cast<const char*>(m_local + 1);
    }

    union {
        char m_local[16];
        struct {
            char m_flag;
            int m_heapSize;
            int m_heapCapacity;
            char* m_heapBuffer;
        };
    };
};

template<class T> struct string_hash_functor;

template<class T>
class array {
public:
    array() : m_buffer(0), m_size(0), m_capacity(0), m_static(false) {}
    void reserve(int capacity);
    void push_back(const T& value)
    {
        const int newSize = m_size + 1;
        if (newSize > m_capacity)
            reserve(newSize + (newSize >> 1));
        memcpy(&m_buffer[m_size], &value, sizeof(T));
        m_size = newSize;
    }

    T* m_buffer;
    int m_size;
    int m_capacity;
    bool m_static;
};

template<class Key, class Value, class Hash>
class hash {
public:
    struct Entry {
        int nextInChain;
        unsigned int hashValue;
        unsigned char keyStorage[20];
        Value value;
    };
    struct Table {
        int entryCount;
        int sizeMask;
    };

    int find_index(const Key& key) const;
    void add(const Key& key, const Value& value);
    Entry& entry(int index)
    {
        return reinterpret_cast<Entry*>(m_table + 1)[index];
    }

    Table* m_table;
};
}

class RenderFX {
public:
    class SearchIndex {
    public:
        class Entry {
        public:
            gameswf::character* character;
            char path[256];
        };
        typedef gameswf::array<Entry>* EntryList;
        typedef gameswf::hash<gameswf::tu_string, EntryList,
                              gameswf::string_hash_functor<gameswf::tu_string> > Hash;

        void Init(RenderFX& owner);
        void Clear();

    private:
        Hash entries;
    };

    gameswf::array<gameswf::character*>& FindCharacters(gameswf::character* root,
                                                        const char* name, int depth);

    unsigned char unknown0[64];
    gameswf::character* root; // +64
};

namespace {
struct SearchWeakProxy {
    int references;
    bool alive;
};

struct SearchCharacterFields {
    unsigned char unknown0[60];
    SearchWeakProxy* parentProxy; // +60
    SearchCharacterFields* parent; // +64
    gameswf::tu_string name; // +68

    SearchCharacterFields* get_parent()
    {
        if (!parent)
            return 0;
        if (!parentProxy->alive) {
            SearchWeakProxy* previous = parentProxy;
            if (__builtin_expect(--previous->references == 0, 1))
                gameswf::free_internal(previous, 0);
            parentProxy = 0;
            parent = 0;
        }
        return parent;
    }
};

inline SearchCharacterFields& searchFields(gameswf::character* character)
{
    return *reinterpret_cast<SearchCharacterFields*>(character);
}
}

void RenderFX::SearchIndex::Init(RenderFX& owner)
{
    Clear();
    gameswf::array<gameswf::character*>& characters = owner.FindCharacters(owner.root, 0, 4);
    for (int i = 0; i < characters.m_size; ++i) {
        gameswf::character* character = characters.m_buffer[i];
        if (searchFields(character).name.length() > 0) {
            const gameswf::tu_string& name = searchFields(character).name;
            EntryList list = 0;
            const int index = entries.find_index(name);
            if (index >= 0) {
                list = entries.entry(index).value;
            } else {
                list = new (swf::DefaultMemHint) gameswf::array<Entry>();
                entries.add(name, list);
            }
            Entry entry;
            memset(&entry, 0, sizeof(entry));
            entry.character = character;
            const char* parts[32];
            int count = 0;
            for (SearchCharacterFields* part = &searchFields(entry.character); part;
                 part = part->get_parent()) {
                if (*part->name.c_str())
                    parts[count++] = part->name.c_str();
            }
            entry.path[0] = 0;
            if (count != 0) {
                for (;;) {
                    strcat(entry.path, parts[--count]);
                    if (count == 0)
                        break;
                    strcat(entry.path, ".");
                }
            }
            list->push_back(entry);
        }
    }
}
