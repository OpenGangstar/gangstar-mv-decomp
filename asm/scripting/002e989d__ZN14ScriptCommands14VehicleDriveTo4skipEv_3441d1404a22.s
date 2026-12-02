/* _ZN14ScriptCommands14VehicleDriveTo4skipEv
 * ScriptCommands::VehicleDriveTo::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56229
 * Address: 0x002e989d  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56229
 * Status: analysis listing
 */

002e989c <_ZN14ScriptCommands14VehicleDriveTo4skipEv>:
  2e989c:	b570      	push	{r4, r5, r6, lr}
  2e989e:	6843      	ldr	r3, [r0, #4]
  2e98a0:	695c      	ldr	r4, [r3, #20]
  2e98a2:	23a0      	movs	r3, #160
  2e98a4:	009b      	lsls	r3, r3, #2
  2e98a6:	58e0      	ldr	r0, [r4, r3]
  2e98a8:	6823      	ldr	r3, [r4, #0]
  2e98aa:	6f9d      	ldr	r5, [r3, #120]
  2e98ac:	6803      	ldr	r3, [r0, #0]
  2e98ae:	6a1b      	ldr	r3, [r3, #32]
  2e98b0:	4798      	blx	r3
  2e98b2:	1c01      	adds	r1, r0, #0
  2e98b4:	1c20      	adds	r0, r4, #0
  2e98b6:	47a8      	blx	r5
  2e98b8:	bd70      	pop	{r4, r5, r6, pc}
