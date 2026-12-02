/* _ZN13ScriptManager16setCanSkipDialogEb
 * ScriptManager::setCanSkipDialog(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49241
 * Address: 0x00306dc9  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49241
 * Status: analysis listing
 */

00306dc8 <_ZN13ScriptManager16setCanSkipDialogEb>:
  306dc8:	23c7      	movs	r3, #199
  306dca:	009b      	lsls	r3, r3, #2
  306dcc:	54c1      	strb	r1, [r0, r3]
  306dce:	4770      	bx	lr
