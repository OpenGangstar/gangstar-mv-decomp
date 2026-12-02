/* _ZN4Data12ActorDriveTo8finalizeEv
 * Data::ActorDriveTo::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69090
 * Address: 0x002eb68d  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDriveTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69090
 * Status: analysis listing
 */

002eb68c <_ZN4Data12ActorDriveTo8finalizeEv>:
  2eb68c:	b510      	push	{r4, lr}
  2eb68e:	1c04      	adds	r4, r0, #0
  2eb690:	68c0      	ldr	r0, [r0, #12]
  2eb692:	2800      	cmp	r0, #0
  2eb694:	d004      	beq.n	2eb6a0 <_ZN4Data12ActorDriveTo8finalizeEv+0x14>
  2eb696:	f795 febf 	bl	281418 <_ZdaPv>
  2eb69a:	2300      	movs	r3, #0
  2eb69c:	60e3      	str	r3, [r4, #12]
  2eb69e:	60a3      	str	r3, [r4, #8]
  2eb6a0:	6960      	ldr	r0, [r4, #20]
  2eb6a2:	2800      	cmp	r0, #0
  2eb6a4:	d004      	beq.n	2eb6b0 <_ZN4Data12ActorDriveTo8finalizeEv+0x24>
  2eb6a6:	f795 feb7 	bl	281418 <_ZdaPv>
  2eb6aa:	2300      	movs	r3, #0
  2eb6ac:	6163      	str	r3, [r4, #20]
  2eb6ae:	6123      	str	r3, [r4, #16]
  2eb6b0:	bd10      	pop	{r4, pc}
