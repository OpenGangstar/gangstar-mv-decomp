// Reconstructed from Miami retail assembly.

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);

class CustomSceneNodeAnimatorSnapShot {
public:
    virtual void unknownVirtual0();
    virtual void unknownVirtual1();
    virtual void unknownVirtual2();
    virtual void unknownVirtual3();
    virtual void unknownVirtual4();
    virtual void unknownVirtual5();
    virtual void unknownVirtual6();
    virtual void unknownVirtual7();
    virtual void unknownVirtual8();
    virtual void unknownVirtual9();
    virtual void unknownVirtual10();
    virtual void unknownVirtual11();
    virtual void unknownVirtual12();
    virtual void unknownVirtual13();
    virtual void unknownVirtual14();
    virtual void unknownVirtual15();
    virtual void unknownVirtual16();
    virtual void unknownVirtual17();
    virtual void unknownVirtual18();
    virtual void unknownVirtual19();
    virtual void unknownVirtual20();
    virtual void unknownVirtual21();
    virtual void unknownVirtual22();
    virtual void unknownVirtual23();
    virtual void unknownVirtual24();
    virtual void unknownVirtual25();
    virtual void unknownVirtual26();
    virtual void unknownVirtual27();
    virtual int getTargetCount();               // slot 28
    virtual int getTargetSize(int target);      // slot 29

    void computeAnimationValues(unsigned int time);

private:
    unsigned char unknown4[36];
    void** m_targets;                           // +40
    unsigned char unknown44[60];
    unsigned char* m_snapshot;                  // +104
    int* m_enabled;                             // +108
};

void CustomSceneNodeAnimatorSnapShot::computeAnimationValues(unsigned int)
{
    int count = getTargetCount();
    unsigned char* source = m_snapshot;
    for (int i = 0; i < count; ++i) {
        void* target = m_targets[i];
        if (m_enabled[i]) {
            int size = getTargetSize(i);
            memcpy(target, source, size);
            source += size;
        }
    }
}
