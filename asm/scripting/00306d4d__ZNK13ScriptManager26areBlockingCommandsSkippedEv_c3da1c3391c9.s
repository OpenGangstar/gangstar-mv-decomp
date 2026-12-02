/* _ZNK13ScriptManager26areBlockingCommandsSkippedEv
 * ScriptManager::areBlockingCommandsSkipped() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53441
 * Address: 0x00306d4d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53441
 * Status: analysis listing
 */

00306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>:
  306d4c:	6903      	ldr	r3, [r0, #16]
  306d4e:	17d8      	asrs	r0, r3, #31
  306d50:	1ac3      	subs	r3, r0, r3
  306d52:	0fd8      	lsrs	r0, r3, #31
  306d54:	4770      	bx	lr
