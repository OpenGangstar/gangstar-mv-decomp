/*
 * Constructor adapted from the West Coast Hustle decompilation contributors,
 * src/game/world/SceneNodeManager.cpp:176-187 at
 * 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt for the MIT notice.
 *
 * The observed tree and pointer-vector storage adapt the restricted
 * WCH SceneNodeManager.h and PointerVector.h declarations.
 *
 * Copyright (c) 1994 Hewlett-Packard Company
 * Copyright (c) 1996,1997 Silicon Graphics Computer Systems, Inc.
 * Copyright (c) 1997 Moscow Center for SPARC Technology
 * Copyright (c) 1999 Boris Fomitchev
 *
 * This material is provided "as is", with absolutely no warranty expressed
 * or implied. Any use is at your own risk.
 *
 * Permission to use or copy this software for any purpose is hereby granted
 * without fee, provided the above notices are retained on all copies.
 * Permission to modify the code and to distribute modified code is granted,
 * provided the above notices are retained, and a notice that the code was
 * modified is included with the above copyright notice.
 *
 * Modified: use only the observed Miami tree header, node count and
 * pointer-vector storage. Leave the four unobserved bytes uninitialized.
 */

unsigned int crcReflect(unsigned int value, char bits);

class SceneNodeManager {
private:
    SceneNodeManager();
    ~SceneNodeManager();

    struct Pool;

    struct PoolIndexLink {
        PoolIndexLink() : parent(0)
        {
            color = false;
            left = this;
            right = this;
        }
        bool color;
        PoolIndexLink* parent;
        PoolIndexLink* left;
        PoolIndexLink* right;
    };

    struct PoolIndex {
        PoolIndex() : size(0) {}
        ~PoolIndex();

        PoolIndexLink header;
        unsigned int size;
        unsigned char unobserved20[4];
    };

    struct PoolRange {
        PoolRange() : first(0), last(0), limit(0) {}
        ~PoolRange();

        Pool** first;
        Pool** last;
        Pool** limit;
    };

    PoolIndex poolIndex;
    PoolRange pools;
    unsigned int crcTable[256];
    int updateTimeRemaining;
    int updateInterval;
};

SceneNodeManager::SceneNodeManager()
{
    updateInterval = 1000;
    updateTimeRemaining = 1000;
    for (unsigned int index = 0; index < 256; ++index) {
        crcTable[index] = crcReflect(index, 8) << 24;
        for (int bit = 0; bit < 8; ++bit)
            crcTable[index] = (crcTable[index] << 1) ^
                ((crcTable[index] & 0x80000000u) ? 0x04c11db7u : 0);
        crcTable[index] = crcReflect(crcTable[index], 32);
    }
}
