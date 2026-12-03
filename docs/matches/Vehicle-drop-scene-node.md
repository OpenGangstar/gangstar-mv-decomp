# Vehicle::dropSceneNode

The reserved Miami game symbol `_ZN7Vehicle13dropSceneNodeEv` is Thumb `0x34bb5d`, even `0x34bb5c`, size 334, SHA-256 `8c727e0e463bf5e4a66fe0c463269ae47adc37b9ab5c6fd0fef657af640e2f45`. At selection, it was pending and absent by address and symbol from main `0d8d390f3790d86e879aff790e56766f5b188851`'s 121 units and 203 function database rows. The live function at `0x35bb5c` equals the retail bytes and all 159 instruction starts. The actual direct caller sites `0x336724`, `0x33a408` and `0x343c6c` come from Boat, Car and Moto cleanup. The function receives the Vehicle pointer in r0. No caller consumes a return value. The excluded alignment NOP `c046` starts at the even end `0x34bcaa` and the next symbol starts at `0x34bcac`. Both boundaries were read from live memory.

Vehicle C1/C2 call the LevelObject constructor on the unadjusted receiver and install the Vehicle primary vptr at +0 from vtable `0x64fe30` +8. The live zero offset-to-top and +4 slot point to the reserved method after the `R_ARM_RELATIVE` adjustment. The qualified base cleanup preserves the unadjusted receiver and directly calls `LevelObject::dropSceneNode()`. The independent base constructors initialize the object scene-node pointer at +16.

The standalone ISceneNode declarations reflect this receiver interface. Its C1 stores the primary vptr from `_ZTVN6glitch5scene10ISceneNodeE` +28 at object +0. The base table starts at `0x655d18`, with a zero offset-to-top at primary address point minus eight. Representative concrete CMeshSceneNode and CEmptySceneNode tables at `0x655910` and `0x6553a0` have the same primary address-point displacement, zero offset-to-top, and consumed slots. The captured live table words match the ELF's Thumb pointers plus the 0x10000 load delta after `R_ARM_RELATIVE`. The exact dynamically instantiated class of each scene node remains unobserved. The matching primary identities across the base and those concrete receivers, and the native node traversal and child attachment path, establish the called interface without relying on a different object's class prefix.

| Selected indirect call site | ISceneNode offset from primary address point | Consumed role |
| --- | --- | --- |
| `0x34bb78` | +72 | `setVisible(false)` on the attached node at Vehicle+624 |
| `0x34bb82` | +92 | `addChild(attachedNode)` on the scene node at Vehicle+16 |
| `0x34bc62`, `0x34bc70` | +96 | `removeChild(pooledNode)` on each light's first or second dummy |

These slots hold Thumb `0x3e93f9`, `0x3ea799` and `0x3e949d` in that order. The LightNodeInfo setup fetches each dummy through `ISceneNode::getSceneNodeFromUID` and attaches its independently pooled node using +92. The cleanup uses those same stored dummy pointers. Earlier partial camera declarations are outside this candidate. All three called scene-node helper bodies were read live and checked directly against the ELF.

The method first hides the +624 node, reloads it for the +16 receiver's attachment call, then clears the field, all under the null guard. It runs qualified LevelObject cleanup next. It clears the ordered words at +908, +652, +656 and +336ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“356. It reads each retained reference at +444 and +448, clears the slot before the corresponding conditional `IReferenceCounted::drop()`, and then clears +452. The wheel loop reads its signed count at +132 and the array at +136. It clears the first word of each 72-byte record. The fresh `hideWheels` and `showWheels` bodies prove the same indexed first word is an ISceneNode pointer.

After clearing +632 and +704, the method obtains the real SceneNodeManager instance once. It drops the two node/pool pairs at +700/+696 and +712/+708 and clears the two node fields. Vehicle constructor and grabSceneNode identify three 36-byte LightNodeInfo records starting at +716. Each record holds the pool at +0, pooled nodes at +4/+8, and UID-derived dummy parents at +12/+16. The method conditionally detaches each child, calls both manager drops unconditionally, clears node/dummy words in order +8/+4/+16/+12, and sets the record's pool to -1. It then sets the byte at +1004 to one. Unconsumed field names, enum/flag declarations and the exact full SDK and Vehicle class layouts remain unresolved.

There are eight actual direct Thumb BL calls into four exact helper identities. The real `SceneNodeManager::drop(int, glitch::scene::ISceneNode*)` takes a non-const node in Miami, returns zero or one, and retains the called pool/drop behavior. Its callers here ignore the result. The representation of the retained-reference members and the bool return declaration are source-level views supported by their observed behavior. The selected body has no literal/data mapping, GOT use or selected dynamic relocation and uses the existing default verifier. Its four register-dispatched calls have no object relocation and are checked directly as retained selected Thumb opcodes.

WCH commit `69988911f45f44aa0abe5305ed57be7161e1d984` preserves the matched 328-byte same-symbol body at Thumb `0x309f0d` with SHA-256 `74afd6cd7fec67c0ece9a00cffc517330df7ba122b0280dc262615ef2154fe40`. The implementation in Vehicle.cpp:4681 is an ownership/cleanup lead. Miami's independently measured scene-node, wheel, pooled-light and smart-reference behavior determines the candidate. The WCH source, headers, manifest and catalogue are pinned Git records and the binary is the pinned WCH ELF. Live WCH MCP was unavailable.

## Original, normal link and production replay

The exact LF C++ has Git blob `6f1f9494cc36d398688c7630d81d0bbd71c54fd4`. GCC 4.4.0 used `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. One compiler invocation produced a 1,596-byte object with exit zero, empty streams and no external retries. All 302 non-relocated selected bytes and all eight canonical Thumb call relocations agree with the retail layout. The four register-dispatched Thumb BLX opcodes are identical.

The normal recipe ran five GNU commands and two objdiff commands. All seven exited zero with empty streams, and there was no additional compiler invocation. The EABI4 declaration object contains four zero-allocation typed Thumb ABS symbols. The EABI5 linked image places the selected 334-byte function at `0x34bb5c` within a sole allocated 336-byte executable section. The following `c046` word is exterior alignment. The entire normal ELF and all three reference stages have no relocation sections or entries. Both objdiff sides report 99.74843% for the raw object and 100% for the normal link.

Production live-retail and retail-free verifier replay both reproduced the identical original and linked ELF from the canonical LF source. All 334 selected bytes, eight direct Thumb destinations and four register BLX opcodes were independently checked in both modes. All eight commands exited zero on their first attempt. The replay compiler emitted 1,809 stderr bytes containing three internally recovered Cygwin fork diagnostics. The other seven commands had empty stderr.

| Artifact | SHA-256 |
| --- | --- |
| LF C++ source | `e970c6099da705b582f5593ad035934cb6f91d65cc4e901f9fae5a9537172ea6` |
| Original GCC object | `7c8826855f72f088967d7806cebdc0e14c0317c1d1311c76b4202b29c4e49e22` |
| Raw selected symbol | `6a90019d0aa5b9c2a9693a5bab9e1d94f042aa26a1b4b2e831ca4d153f4e1109` |
| Linked normal ELF | `7251ff882f6dcd48767fe47c1af7340c39628b62bb8f9ac58264dacda27db5bf` |
| Linked selected symbol and retail | `8c727e0e463bf5e4a66fe0c463269ae47adc37b9ab5c6fd0fef657af640e2f45` |
| Normalized retail reference | `35364d6f1bfe6770ab472aaef1aac839e72cb8e49dc34e271b5b01f620a7afdd` |
| Production live/replay proof | `0bf3271f63b5884dd66b1e96c424261f61907f30d90cef482dd570fa0be9af2c` |

The WCH source provenance is pinned at `69988911f45f44aa0abe5305ed57be7161e1d984`.

- `src/game/vehicles/Vehicle.cpp` has Git blob `c917e890f322ae165c97c99deaf36d3f91abcb63` and SHA-256 `cc9b130453f74c3d92b179ae97b345fb0d8460dc8de2c0c819435766d8aa5431`.
- `src/game/vehicles/Vehicle.h` has Git blob `7ca84a122126f4f4d1b596b782f0b893dbbbc2a4` and SHA-256 `150c446840f2fcc405624271ae3585f5cd9c483288a8f06e7594dfb45b3113d2`.
- `src/game/world/LevelObject.h` has Git blob `344941d004589397e372c72be1ac4575f67bde6a` and SHA-256 `98c4a53d9d9ab19ca5331d68b890fac201fa09fa266f069868e44307e12d0e39`.
- `src/game/core/SceneNode.h` has Git blob `8cb5c5fee53a4c9c31e992b771a6de133b5f860d` and SHA-256 `7b411c8e921b4988a9947e0338dcb941ae5b37cc557213a5aa82cf03916bc71a`.
- `src/game/world/SceneNodeManager.h` has Git blob `ab70dd9369e09ccd472aae6022d19e88282c3d99` and SHA-256 `0aa98c8c2b7c8dd3f620cda2a7e7df094883f2557ae9b12fe60ff0c807ff0add`.
- `config/matches/vehicle-cleanup.json` has Git blob `268a679cd9b6a0b1ab3787701d199f05da906a01` and SHA-256 `e41644aa4580e75bd11266260dc41f1b9881f5b33c42e753725f7be1b5c073c0`.
- `config/functions.tsv` has Git blob `914b980d90c56e53668dc27190ba6476e1e9a932` and SHA-256 `47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603`.

The selected match contributes one game function and 334 code bytes. The binding metadata, exterior alignment, helpers, and separate data earn zero additional credit. The frozen 122-unit retail record passed at 183 functions and 18,084 code bytes, preserving all 363 previous containers. A fresh integration also reproduced Vehicle and Billboard together in both production modes; its proof SHA-256 is `f223d69c5cfdd9f4b980c5d5d73aebcada46edb2aa7fb724fe77e2c56ce580e4`. Final 123-unit retail recording and rebuilding passed at 184 functions, 18,432 code bytes and 256 data bytes. All 369 containers reproduce exactly, with report SHA-256 `a15fee557e8ef97876d83b6689a6441c9cceea16b1326bec992c16773b7de579`. The 208-row regression passed all 592 required ARM tests; repository and generated-progress checks passed. Clean-clone and publication evidence are recorded with the integrating pull request.
