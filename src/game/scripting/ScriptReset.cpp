// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: commandIndex +8 and state +24.
class Script {
public:
    // The ARM EABI toolchain uses short enums; the state store is word-sized.
    enum eState { StateIdle, StateForceWord = 0x7fffffff };
    void reset(eState state);

private:
    unsigned char unknown0[8];
    int commandIndex;  // +8
    unsigned char unknown12[12];
    eState state;      // +24
};

void Script::reset(eState newState)
{
    commandIndex = -1;
    state = newState;
}
