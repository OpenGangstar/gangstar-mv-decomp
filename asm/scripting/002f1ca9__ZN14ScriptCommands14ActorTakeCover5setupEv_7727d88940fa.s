/* _ZN14ScriptCommands14ActorTakeCover5setupEv
 * ScriptCommands::ActorTakeCover::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48833
 * Address: 0x002f1ca9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48833
 * Status: analysis listing
 */

002f1ca8 <_ZN14ScriptCommands14ActorTakeCover5setupEv>:
  2f1ca8:	b510      	push	{r4, lr}
  2f1caa:	1c03      	adds	r3, r0, #0
  2f1cac:	6959      	ldr	r1, [r3, #20]
  2f1cae:	6840      	ldr	r0, [r0, #4]
  2f1cb0:	f7f6 f8e2 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1cb4:	6802      	ldr	r2, [r0, #0]
  2f1cb6:	238c      	movs	r3, #140
  2f1cb8:	005b      	lsls	r3, r3, #1
  2f1cba:	58d3      	ldr	r3, [r2, r3]
  2f1cbc:	4798      	blx	r3
  2f1cbe:	bd10      	pop	{r4, pc}
