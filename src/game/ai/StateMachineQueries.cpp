// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ai/StateMachine.cpp:34. See src/game/world/WCH-LICENSE.txt.
// Partial Miami layout: the timestamp double is at +0x18.

class StateMachine {
public:
    void _trace(const char* message) const;
    double getTimeStamp() const;
    int getDrawingLayer() const;

private:
    unsigned char unknown00[0x18];
    double timestamp;   // +0x18
};

void StateMachine::_trace(const char*) const {}
double StateMachine::getTimeStamp() const { return timestamp; }
int StateMachine::getDrawingLayer() const { return -1; }
