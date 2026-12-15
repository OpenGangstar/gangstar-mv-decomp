// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp:1352. See src/game/world/WCH-LICENSE.txt.
// Miami inlines the as_value constructors and destructor.

namespace gameswf {

// Partial 12-byte Miami as_value: flags byte, type byte, 4-aligned payload.
#pragma pack(push, 4)
class as_value {
public:
    enum type { UNDEFINED = 0, NUMBER = 2 };

    explicit as_value(const char* value) : m_flags(0), m_type(UNDEFINED) { set_string(value); }
    ~as_value() { drop_refs(); }

    void set_string(const char* value);
    void drop_refs();

private:
    unsigned char m_flags; // +0
    unsigned char m_type;  // +1
    union {
        double m_number;   // +4
        void* m_object;
    };
};
#pragma pack(pop)

}

class RenderFX {
public:
    void SetMember(const char* characterName, const char* member, gameswf::as_value& value);
    void SetMember(const char* characterName, const char* member, const char* value);
};

void RenderFX::SetMember(const char* characterName, const char* member, const char* value)
{
    gameswf::as_value memberValue(value);
    SetMember(characterName, member, memberValue);
}
