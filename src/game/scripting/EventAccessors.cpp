// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/scripting/EventManager.cpp:15 and src/game/core/GameEvents.h.
// See src/game/world/WCH-LICENSE.txt. Partial Miami ABI views. EventManager::_trace moved
// to the EventManager.cpp TU unit.
class IEvent {
public:
    int getEventID() const;

private:
    const void* vtable; // +0
    int eventID;        // +4
};

int IEvent::getEventID() const
{
    return eventID;
}
