/* _ZN4Data9ActorSail8finalizeEv
 * Data::ActorSail::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47862
 * Address: 0x002eb6b5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSail
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47862
 * Status: analysis listing
 */

002eb6b4 <_ZN4Data9ActorSail8finalizeEv>:
  2eb6b4:	b510      	push	{r4, lr}
  2eb6b6:	1c04      	adds	r4, r0, #0
  2eb6b8:	68c0      	ldr	r0, [r0, #12]
  2eb6ba:	2800      	cmp	r0, #0
  2eb6bc:	d004      	beq.n	2eb6c8 <_ZN4Data9ActorSail8finalizeEv+0x14>
  2eb6be:	f795 feab 	bl	281418 <_ZdaPv>
  2eb6c2:	2300      	movs	r3, #0
  2eb6c4:	60e3      	str	r3, [r4, #12]
  2eb6c6:	60a3      	str	r3, [r4, #8]
  2eb6c8:	bd10      	pop	{r4, pc}
