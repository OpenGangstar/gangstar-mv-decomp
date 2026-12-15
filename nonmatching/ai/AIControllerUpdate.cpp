// Reconstructed from Miami retail assembly and the Ghidra decompile
// (no WCH counterpart). AIController keeps two double-buffered sets of
// Decision stacks: last frame's (+0x180, depth +0x0c0) and the one being
// built (+0x184, depth +0x17c). Behavior virtual slots: canEnter +0,
// canExit +4, enter +8, update +12, exit +16.

class LevelObject;

class Behavior {
public:
    struct Child {
        int behaviorId;             // +0x00
        int scriptId;               // +0x04
        const Behavior* behavior;   // +0x08
        int* predicate;             // +0x0c
        void* transition;           // +0x10

        void applyTransition(LevelObject* object) const;
    };

    virtual bool canEnter(const LevelObject* object) const;
    virtual bool canExit(const LevelObject* object) const;
    virtual void enter(LevelObject* object) const;
    virtual void update(LevelObject* object, int elapsed) const;
    virtual void exit(LevelObject* object) const;

    const Child* resolveChild(const LevelObject* object, int list) const;
};

struct BehaviorState {
    const Behavior* behavior;   // +0x00
    int elapsed;                // +0x04
};

class AIController {
public:
    class Decision {
    public:
        BehaviorState* top();
        bool push(const Behavior* behavior);
        bool pop();

        BehaviorState states[11];   // +0x00
        int count;                  // +0x58
    };

    void update(int elapsed);

private:
    LevelObject* owner;             // +0x000
    const Behavior* behavior;       // +0x004
    unsigned char unknown008[0x0c0 - 0x008];
    int prevDepth;                  // +0x0c0
    unsigned char unknown0c4[0x17c - 0x0c4];
    int curDepth;                   // +0x17c
    Decision* prevStacks;           // +0x180
    Decision* curStacks;            // +0x184
};

void AIController::update(int elapsed)
{
    const Behavior* next;
    if (behavior && behavior->canEnter(owner) && (next = behavior) != 0) {
        while (curDepth < 2) {
            int level;
            const Behavior::Child* child;
            int descend;
            if (curDepth >= prevDepth || next != prevStacks[curDepth].states[0].behavior) {
                level = 0;
                child = 0;
                descend = 1;
            } else {
                curStacks[curDepth] = prevStacks[curDepth];
                const Behavior* last = 0;
                for (level = curStacks[curDepth].count; level > 0; --level) {
                    last = curStacks[curDepth].states[level - 1].behavior;
                    if (!last->canExit(owner))
                        break;
                }
                child = 0;
                descend = 1;
                if (level != 0) {
                    child = last->resolveChild(owner, 0);
                    if (!child)
                        goto unwind;
                    next = child->behavior;
                    descend = level <= 10;
                }
            }
            if (next && descend) {
                for (;;) {
                    if (next != curStacks[curDepth].states[level].behavior) {
                        while (level < curStacks[curDepth].count) {
                            curStacks[curDepth].top()->behavior->exit(owner);
                            curStacks[curDepth].pop();
                        }
                        if (child)
                            child->applyTransition(owner);
                        next->enter(owner);
                        curStacks[curDepth].push(next);
                    }
                    child = next->resolveChild(owner, 0);
                    ++level;
                    if (!child)
                        break;
                    next = child->behavior;
                    if (level > 10 || !next)
                        break;
                }
            }
        unwind:
            while (curStacks[curDepth].count > level) {
                curStacks[curDepth].top()->behavior->exit(owner);
                curStacks[curDepth].pop();
            }
            const Behavior::Child* alternative = 0;
            for (int k = curStacks[curDepth].count - 1; k > 0; ) {
                alternative = curStacks[curDepth].states[k].behavior->resolveChild(owner, 1);
                --k;
                if (alternative)
                    break;
            }
            ++curDepth;
            if (!alternative)
                break;
            next = alternative->behavior;
            if (!next)
                break;
        }
    }
    while (curDepth < prevDepth) {
        while (prevStacks[prevDepth - 1].count != 0) {
            prevStacks[prevDepth - 1].top()->behavior->exit(owner);
            prevStacks[prevDepth - 1].pop();
        }
        --prevDepth;
    }
    while (prevDepth != 0) {
        while (prevStacks[prevDepth - 1].count != 0)
            prevStacks[prevDepth - 1].pop();
        --prevDepth;
    }
    for (int i = 0; i < curDepth; ++i) {
        for (int j = 0; j < curStacks[i].count; ++j)
            curStacks[i].states[j].behavior->update(owner, elapsed);
    }
    Decision* swap = curStacks;
    curStacks = prevStacks;
    prevStacks = swap;
    prevDepth = curDepth;
    curDepth = 0;
}
