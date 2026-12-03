# SceneNodeManager::manage bounded research

Miami Thumb export 0x2b3781 spans 148 selected bytes and 73 instructions. Fresh Ghidra memory, full listing and the retail ELF agree. Seven WarmUp callers and eight primary virtual-table prefixes were verified. No selected literal, GOT address computation or retail relocation is present.

The manager and selected pool each expose begin/end pointers at +24/+28. A negative pool ID, an unsigned out-of-range ID or a null owner returns false. A nonpositive request returns true before loading a pool. The loop snapshots the signed node count, reloads the array base each iteration and skips nodes whose parameter pointer at +8 is set. For unprepared nodes it calls real Thumb Node::setupUnmanaged at 0x2b3749, then reloads the current base and node before calling owner slot +8. The saved node address receives the returned word at +16.

The tested primary slot prefix is grabSceneNode, dropSceneNode and setupSceneNode. Base and NPC paths return relocated pointers to the actual cleanup handlers. The Node destructor tests +16 and invokes a nonnull value with zero pool ID, the pointer at Node +4, zero count and the pointer at Node +8. C4 models the verified argument ABI and a void cleanup result because the consumer discards it. The original typedef, complete class hierarchy and unrelated layouts remain open.

The matched WCH source is SceneNodeManager.cpp:358 at 69988911f45f44aa0abe5305ed57be7161e1d984, Git blob d3ba8e931049ef859bdd279c6fd67f045bb60ce1. Its same-symbol Thumb body is 136 bytes at 0x321699. WCH uses a virtual setup call but declares its result void. Miami's result and store are independently established. The WCH MIT notice remains at src/game/world/WCH-LICENSE.txt. Live WCH MCP was unavailable.

| Probe | Selected bytes | Raw objdiff on both sides | Change tested |
| --- | ---: | ---: | --- |
| C1 | 144 | 87.712326% | Partial storage model and manual dispatch |
| C2 | 148 | 95.79452% | Separate range and null-owner guards |
| C3 | 148 | 95.79452% | Verified partial virtual interface with opaque result |
| C4 | 148 | 95.79452% | Cleanup pointer return and Node field |

C2 through C4 emitted byte-identical original objects and identical raw reports. They place the direct and computed calls at retail offsets +0x6e and +0x8c. Twenty-one unrelocated bytes still differ, including owner and prepared-node register assignments, virtual argument scheduling, count and pool-index temporaries, and latch branch orientation. The raw reference contains all 148 selected retail bytes with no relocations or exterior alignment. None of the probes established a linked or production match.

C4 is retained because the pointer category follows the observed callback consumer. The archived source omits one surplus terminal blank line. The original compiled source and all four GCC objects remain independently pinned. This inactive archive adds zero function, code, data, dependency and complete-unit credit.

To reproduce the C4 source probe with the pinned ARM GCC 4.4.0 on PATH, run from the repository root.

~~~sh
mkdir -p build/nonmatching
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/world/SceneNodeManagerManage.cpp -o build/nonmatching/scenenode-manager-manage.o
~~~
