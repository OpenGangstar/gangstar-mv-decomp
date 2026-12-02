/* _ZN14ScriptCommands10ObjectStop5setupEv
 * ScriptCommands::ObjectStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47822
 * Address: 0x002f1bb5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47822
 * Status: analysis listing
 */

002f1bb4 <_ZN14ScriptCommands10ObjectStop5setupEv>:
  2f1bb4:	b510      	push	{r4, lr}
  2f1bb6:	1c03      	adds	r3, r0, #0
  2f1bb8:	6959      	ldr	r1, [r3, #20]
  2f1bba:	6840      	ldr	r0, [r0, #4]
  2f1bbc:	f7f6 f95c 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1bc0:	6802      	ldr	r2, [r0, #0]
  2f1bc2:	23a4      	movs	r3, #164
  2f1bc4:	58d3      	ldr	r3, [r2, r3]
  2f1bc6:	4798      	blx	r3
  2f1bc8:	bd10      	pop	{r4, pc}
