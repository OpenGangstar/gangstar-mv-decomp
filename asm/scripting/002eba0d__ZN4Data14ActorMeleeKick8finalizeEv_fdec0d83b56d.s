/* _ZN4Data14ActorMeleeKick8finalizeEv
 * Data::ActorMeleeKick::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66266
 * Address: 0x002eba0d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeKick
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66266
 * Status: analysis listing
 */

002eba0c <_ZN4Data14ActorMeleeKick8finalizeEv>:
  2eba0c:	b510      	push	{r4, lr}
  2eba0e:	1c04      	adds	r4, r0, #0
  2eba10:	68c0      	ldr	r0, [r0, #12]
  2eba12:	2800      	cmp	r0, #0
  2eba14:	d004      	beq.n	2eba20 <_ZN4Data14ActorMeleeKick8finalizeEv+0x14>
  2eba16:	f795 fcff 	bl	281418 <_ZdaPv>
  2eba1a:	2300      	movs	r3, #0
  2eba1c:	60e3      	str	r3, [r4, #12]
  2eba1e:	60a3      	str	r3, [r4, #8]
  2eba20:	bd10      	pop	{r4, pc}
