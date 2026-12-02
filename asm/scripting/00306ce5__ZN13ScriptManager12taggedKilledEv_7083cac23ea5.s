/* _ZN13ScriptManager12taggedKilledEv
 * ScriptManager::taggedKilled()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54781
 * Address: 0x00306ce5  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54781
 * Status: analysis listing
 */

00306ce4 <_ZN13ScriptManager12taggedKilledEv>:
  306ce4:	6c03      	ldr	r3, [r0, #64]
  306ce6:	2b00      	cmp	r3, #0
  306ce8:	dd01      	ble.n	306cee <_ZN13ScriptManager12taggedKilledEv+0xa>
  306cea:	3b01      	subs	r3, #1
  306cec:	6403      	str	r3, [r0, #64]
  306cee:	4770      	bx	lr
