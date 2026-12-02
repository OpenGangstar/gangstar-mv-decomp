/* _ZN13ScriptManager20skipBlockingCommandsEv
 * ScriptManager::skipBlockingCommands()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47923
 * Address: 0x00306d45  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47923
 * Status: analysis listing
 */

00306d44 <_ZN13ScriptManager20skipBlockingCommandsEv>:
  306d44:	6903      	ldr	r3, [r0, #16]
  306d46:	3301      	adds	r3, #1
  306d48:	6103      	str	r3, [r0, #16]
  306d4a:	4770      	bx	lr
