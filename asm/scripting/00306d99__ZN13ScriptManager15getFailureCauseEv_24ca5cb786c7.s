/* _ZN13ScriptManager15getFailureCauseEv
 * ScriptManager::getFailureCause()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49073
 * Address: 0x00306d99  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49073
 * Status: analysis listing
 */

00306d98 <_ZN13ScriptManager15getFailureCauseEv>:
  306d98:	4b02      	ldr	r3, [pc, #8]	(306da4 <_ZN13ScriptManager15getFailureCauseEv+0xc>)
  306d9a:	4a03      	ldr	r2, [pc, #12]	(306da8 <_ZN13ScriptManager15getFailureCauseEv+0x10>)
  306d9c:	447b      	add	r3, pc
  306d9e:	589b      	ldr	r3, [r3, r2]
  306da0:	6818      	ldr	r0, [r3, #0]
  306da2:	4770      	bx	lr
  306da4:	0036cde8 	.word	0x0036cde8
  306da8:	00002568 	.word	0x00002568
