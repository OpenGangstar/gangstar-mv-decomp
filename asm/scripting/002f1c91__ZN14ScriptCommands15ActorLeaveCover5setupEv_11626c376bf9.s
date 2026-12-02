/* _ZN14ScriptCommands15ActorLeaveCover5setupEv
 * ScriptCommands::ActorLeaveCover::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58568
 * Address: 0x002f1c91  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58568
 * Status: analysis listing
 */

002f1c90 <_ZN14ScriptCommands15ActorLeaveCover5setupEv>:
  2f1c90:	b510      	push	{r4, lr}
  2f1c92:	1c03      	adds	r3, r0, #0
  2f1c94:	6959      	ldr	r1, [r3, #20]
  2f1c96:	6840      	ldr	r0, [r0, #4]
  2f1c98:	f7f6 f8ee 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1c9c:	6802      	ldr	r2, [r0, #0]
  2f1c9e:	238e      	movs	r3, #142
  2f1ca0:	005b      	lsls	r3, r3, #1
  2f1ca2:	58d3      	ldr	r3, [r2, r3]
  2f1ca4:	4798      	blx	r3
  2f1ca6:	bd10      	pop	{r4, pc}
