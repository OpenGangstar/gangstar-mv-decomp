// Reconstructed from Miami retail assembly. MenuManager, Message, AnimObject
// and ASprite are minimal partial views.

class MenuManager {
public:
    enum eText {
        TEXT_OBJECTIVE_PREFIX = 10,
        TEXT_FORCE_INT = 0x7fffffff
    };

    static MenuManager* getInstance();
    void setText(eText text, int value, int* arguments);
    int getTextWidth(eText text) const;
};

class ASprite {
public:
    const int* GetAnimFrameBoundingRect(int animation, int frame) const;
};

class AnimObject {
public:
    void SetPosition(float x, float y, float z);
    void Restart();

    int unknown00;
    float x;          // +4
    float y;          // +8
    unsigned char unobserved0c[0x28 - 0xc];
    ASprite* sprite;  // +0x28
};

class Message {
public:
    void setMessage(int id, int duration, MenuManager::eText text);

protected:
    unsigned char unobserved00[0x58];
    AnimObject* anim;            // +0x58
    unsigned char unobserved5c[0x64 - 0x5c];
    MenuManager::eText textId;   // +0x64
    unsigned char unobserved68[0x6c - 0x68];
    int animation;               // +0x6c
};

class MissionObjective : public Message {
public:
    void setMessage(int id, int duration, MenuManager::eText text);
};

void MissionObjective::setMessage(int id, int duration, MenuManager::eText text)
{
    MenuManager::getInstance()->setText(textId, id, 0);
    int width = MenuManager::getInstance()->getTextWidth(MenuManager::TEXT_OBJECTIVE_PREFIX);
    MenuManager::getInstance()->setText(textId, -1, 0);
    Message::setMessage(id, duration, text);
    const int* rect = anim->sprite->GetAnimFrameBoundingRect(animation, 0);
    const int labelWidth = static_cast<int>(static_cast<unsigned int>(rect[0] - rect[1]) + 100u);
    anim->SetPosition(static_cast<float>(labelWidth + width), anim->y, 0.0f);
    anim->Restart();
}
