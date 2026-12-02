/* _ZNK13ScriptManager13canSkipDialogEv
 * ScriptManager::canSkipDialog() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72258
 * Address: 0x00306dc1  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72258
 * Status: analysis listing
 */

00306dc0 <_ZNK13ScriptManager13canSkipDialogEv>:
  306dc0:	23c7      	movs	r3, #199
  306dc2:	009b      	lsls	r3, r3, #2
  306dc4:	5cc0      	ldrb	r0, [r0, r3]
  306dc6:	4770      	bx	lr
