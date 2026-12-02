/* _ZNK13ScriptManager16getCurrentDialogEv
 * ScriptManager::getCurrentDialog() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72097
 * Address: 0x00306db1  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72097
 * Status: analysis listing
 */

00306db0 <_ZNK13ScriptManager16getCurrentDialogEv>:
  306db0:	23c6      	movs	r3, #198
  306db2:	009b      	lsls	r3, r3, #2
  306db4:	58c0      	ldr	r0, [r0, r3]
  306db6:	4770      	bx	lr
