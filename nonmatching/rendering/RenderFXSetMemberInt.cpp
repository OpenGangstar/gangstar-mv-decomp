// Nonmatching fragment for src/game/rendering/menufx.cpp (tu-menufx); see RenderFXSetMemberInt.md.

// The as_value payload, copied whole because it is only 4-aligned inside the value.
union as_value_payload {
    double m_number;
    void* m_object;
};

// class gameswf::as_value (inside #pragma pack(push, 4)); m_payload replaces the anonymous union at +4:
    explicit as_value(int value) : m_flags(0), m_type(NUMBER)
    {
        as_value_payload payload;
        payload.m_number = value;
        m_payload = payload;
    }

void RenderFX::SetMember(const char* characterName, const char* member, int value)
{
    gameswf::as_value memberValue(value);
    SetMember(characterName, member, memberValue);
}
