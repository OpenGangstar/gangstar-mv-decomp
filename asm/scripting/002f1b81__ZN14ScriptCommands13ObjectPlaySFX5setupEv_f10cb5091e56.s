/* _ZN14ScriptCommands13ObjectPlaySFX5setupEv
 * ScriptCommands::ObjectPlaySFX::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69497
 * Address: 0x002f1b81  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69497
 * Status: analysis listing
 */

002f1b80 <_ZN14ScriptCommands13ObjectPlaySFX5setupEv>:
  2f1b80:	b510      	push	{r4, lr}
  2f1b82:	1c04      	adds	r4, r0, #0
  2f1b84:	69a1      	ldr	r1, [r4, #24]
  2f1b86:	6840      	ldr	r0, [r0, #4]
  2f1b88:	f7f6 f976 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1b8c:	6802      	ldr	r2, [r0, #0]
  2f1b8e:	23cc      	movs	r3, #204
  2f1b90:	6921      	ldr	r1, [r4, #16]
  2f1b92:	58d3      	ldr	r3, [r2, r3]
  2f1b94:	4798      	blx	r3
  2f1b96:	bd10      	pop	{r4, pc}
