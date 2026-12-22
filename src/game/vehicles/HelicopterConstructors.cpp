// Reconstructed from Miami retail assembly.

void* CustomAlloc(unsigned int size, const char* file, int line, int category);

inline void* operator new[](unsigned int, void* where) { return where; }

namespace glitch { namespace scene { class ISceneNode; } }

struct WheelInfo
{
    WheelInfo()
        : node(0), skidNode(0), touching(false),
          f0c(0.0f), f10(0.0f), f14(0.0f), f18(0.0f), f1c(0.0f),
          f20(0.0f), f24(0.0f), f28(0.0f), f2c(0.0f), f30(0.0f),
          skidding(false), f38(0.0f), f3c(0.0f), f40(0.0f), surface(0)
    {
    }

    void reset()
    {
        node = 0;
        skidNode = 0;
        touching = false;
        f0c = 0.0f; f10 = 0.0f; f14 = 0.0f; f18 = 0.0f; f1c = 0.0f;
        f20 = 0.0f; f24 = 0.0f; f28 = 0.0f; f2c = 0.0f; f30 = 0.0f;
        skidding = false;
        f40 = 0.0f;
        f3c = 0.0f;
        f38 = 0.0f;
        surface = 0;
    }

    glitch::scene::ISceneNode* node;        // 0x00
    glitch::scene::ISceneNode* skidNode;    // 0x04
    bool touching;                          // 0x08
    float f0c, f10, f14, f18, f1c, f20, f24, f28, f2c, f30;
    bool skidding;                          // 0x34
    float f38, f3c, f40;
    int surface;                            // 0x44
};

class LevelObject
{
public:
    virtual void v0();
    virtual void v1();
    virtual void v2();
    virtual void v3();
    virtual void v4();
    virtual void v5();
    virtual void v6();
    virtual void v7();
    virtual void v8();
    virtual void v9();
    virtual void v10();
    virtual void v11();
    virtual void v12();
    virtual void v13();
    virtual void v14();
    virtual void v15();
    virtual void v16();
    virtual void v17();
    virtual void v18();
    virtual void v19();
    virtual void v20();
    virtual void v21();
    virtual void v22();
    virtual void v23();
    virtual void v24();
    virtual void v25();
    virtual void v26();
    virtual void v27();
    virtual void v28();
    virtual void v29();
    virtual void v30();
    virtual void v31();
    virtual void v32();
    virtual void v33();
    virtual void v34();
    virtual void v35();
    virtual void v36();
    virtual void v37();
    virtual void v38();
    virtual void v39();
    virtual void v40();
    virtual void v41();
    virtual void v42();
    virtual void v43();
    virtual void v44();
    virtual void v45();
    virtual void v46();
    virtual void v47();
    virtual void v48();
    virtual void v49();
    virtual void v50();
    virtual void v51();
    virtual void v52();
    virtual void v53();
    virtual void v54();
    virtual void v55();
    virtual void v56();
    virtual void v57();
    virtual void v58();
    virtual void v59();
    virtual void v60();
    virtual void v61();
    virtual void v62();
    virtual void v63();
    virtual void v64();
    virtual void v65();
    virtual void v66();
    virtual void v67();
    virtual void v68();
    virtual void v69();
    virtual void v70();
    virtual void v71();
    virtual void v72();
    virtual void v73();
    virtual void v74();
    virtual void v75();
    virtual void v76();
    virtual void v77();
    virtual void v78();
    virtual void v79();
    virtual void v80();
    virtual void v81();
    virtual void v82();
    virtual void v83();
    virtual void v84();
    virtual void v85();
    virtual void v86();
    virtual void v87();
    virtual void v88();
    virtual void v89();
    virtual void v90();
    virtual void v91();
    virtual void v92();
    virtual void v93();
    virtual void v94();
    virtual void v95();
    virtual void v96();
    virtual void v97();
    virtual void v98();
    virtual void v99();
    virtual void v100();

    char m_pad04[0x2c - 0x04];
};

class ISoundEmitter
{
public:
    virtual void emitterSlot0();
};

class Vehicle : public LevelObject, public ISoundEmitter
{
public:
    Vehicle();

    char m_pad30[0x6c - 0x30];
    bool m_hasWheels;                       // 0x6c
    char m_pad6d[0x84 - 0x6d];
    int m_wheelCount;                       // 0x84
    WheelInfo* m_wheels;                    // 0x88
    char m_pad8c[0xbc - 0x8c];
    bool m_xbc;                             // 0xbc
    char m_padbd[0x41c - 0xbd];
};

class Helicopter : public Vehicle
{
public:
    Helicopter();
    virtual void v0();
    virtual void heliSlot101();

    float m_x41c;                           // 0x41c
    float m_x420;                           // 0x420
    glitch::scene::ISceneNode* m_rotorMeshes[2];        // 0x424
    glitch::scene::ISceneNode* m_rotorAlphaMeshes[2];   // 0x42c
    float m_x434;                           // 0x434
    float m_x438;                           // 0x438
    float m_x43c;                           // 0x43c
    int m_x440;                             // 0x440
    float m_x444;                           // 0x444
    int m_x448;                             // 0x448
    int m_x44c;                             // 0x44c
    int m_x450;                             // 0x450
    float m_x454;                           // 0x454
};

Helicopter::Helicopter()
{
    m_x41c = 0.0f;
    m_x420 = 0.0f;
    m_rotorMeshes[0] = 0;
    m_rotorMeshes[1] = 0;
    m_rotorAlphaMeshes[0] = 0;
    m_rotorAlphaMeshes[1] = 0;
    m_x434 = 0.0f;
    m_x438 = 0.0f;
    m_x43c = 0.0f;
    m_x440 = 0;
    m_x444 = 0.0f;
    m_x448 = -1;
    m_x44c = -1;
    m_x450 = -1;
    m_x454 = 0.03f;
    m_xbc = false;
    m_hasWheels = true;
    m_wheelCount = 4;
    m_wheels = new (CustomAlloc(m_wheelCount * sizeof(WheelInfo),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Helicopter.cpp", 70, 2)) WheelInfo[m_wheelCount];
    for (int i = 0; i < m_wheelCount; i++)
        m_wheels[i].reset();
}
