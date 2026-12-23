// Nonmatching fragment for src/game/rendering/menufx.cpp (tu-menufx); see RenderFXSearchIndexInit.md.

// class gameswf::tu_string:
    int size() const
    {
        if (m_local.m_size == -1)
            return m_heap.m_size - 1;
        return m_local.m_size - 1;
    }

// template class gameswf::hash, in place of the untyped table:
    int find_index(const K& key) const;
    void add(const K& key, const V& value);
    V& value_at(int index) { return m_table->entries[index].value; }

private:
    struct entry {
        int m_next_in_chain;
        unsigned int m_hash_value;
        unsigned char m_key[20];
        V value;
    };
    struct table {
        int m_entry_count;
        int m_size_mask;
        entry entries[1];
    };

    table* m_table;

// class gameswf::character, before m_name:
    weak_ptr<character> m_parent;  // +0x3c

// class RenderFX::SearchIndex:
        class Entry {
        public:
            Entry() { __builtin_memset(this, 0, sizeof(*this)); }

            gameswf::character* character;
            char path[256];
        };

// Files every named character under its name, with the dotted path from the root.
void RenderFX::SearchIndex::Init(RenderFX& owner)
{
    Clear();
    const gameswf::array<gameswf::character*>& characters = owner.FindCharacters(owner.context, 0, 4);
    for (int i = 0; i < characters.size(); ++i) {
        gameswf::character* character = characters[i];
        if (character->m_name.size() > 0) {
            gameswf::array<Entry>* list = 0;
            const int index = entries.find_index(character->m_name);
            if (index >= 0) {
                list = entries.value_at(index);
            } else {
                list = new (swf::MemHintDefault) gameswf::array<Entry>();
                entries.add(character->m_name, list);
            }
            Entry entry;
            entry.character = character;
            const char* parts[32];
            int count = 0;
            while (character) {
                if (*reinterpret_cast<const signed char*>(character->m_name.c_str()) != 0)
                    parts[count++] = character->m_name.c_str();
                character = character->m_parent.get_ptr_inline();
            }
            entry.path[0] = 0;
            for (int part = count - 1; part >= 0; --part) {
                __builtin_strcat(entry.path, parts[part]);
                if (part > 0)
                    __builtin_strcat(entry.path, ".");
            }
            list->push_back_construct(entry);
        }
    }
}
