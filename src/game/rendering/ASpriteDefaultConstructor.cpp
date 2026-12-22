// Reconstructed from Miami retail assembly.

class ASprite {
public:
    ASprite();
    virtual ~ASprite();

private:
    void* m_data;           // +4
    bool m_flag8;           // +8
    void* m_value12;        // +12
    unsigned char unknown16[16];
    bool m_flag32;          // +32
    bool m_flag33;          // +33
    void* m_value36;        // +36
    void* m_value40;        // +40
    int m_index44;          // +44
    int m_index48;          // +48
};

ASprite::ASprite()
    : m_data(0), m_flag8(false), m_value12(0), m_flag32(false), m_flag33(true),
      m_value36(0), m_value40(0), m_index44(-1), m_index48(-1)
{
}
