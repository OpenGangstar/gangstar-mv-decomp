/* _ZN4Data15ActorStartClimbD1Ev
 * Data::ActorStartClimb::~ActorStartClimb()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67650
 * Address: 0x002ec62d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStartClimb
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67650
 * Status: analysis listing
 */

002ec62c <_ZN4Data15ActorStartClimbD1Ev>:
  2ec62c:	b510      	push	{r4, lr}
  2ec62e:	4b07      	ldr	r3, [pc, #28]	(2ec64c <_ZN4Data15ActorStartClimbD1Ev+0x20>)
  2ec630:	4a07      	ldr	r2, [pc, #28]	(2ec650 <_ZN4Data15ActorStartClimbD1Ev+0x24>)
  2ec632:	1c04      	adds	r4, r0, #0
  2ec634:	447b      	add	r3, pc
  2ec636:	589a      	ldr	r2, [r3, r2]
  2ec638:	3208      	adds	r2, #8
  2ec63a:	6002      	str	r2, [r0, #0]
  2ec63c:	68c0      	ldr	r0, [r0, #12]
  2ec63e:	2800      	cmp	r0, #0
  2ec640:	d001      	beq.n	2ec646 <_ZN4Data15ActorStartClimbD1Ev+0x1a>
  2ec642:	f794 fee9 	bl	281418 <_ZdaPv>
  2ec646:	1c20      	adds	r0, r4, #0
  2ec648:	bd10      	pop	{r4, pc}
  2ec64a:	46c0      	nop			(mov r8, r8)
  2ec64c:	00387550 	.word	0x00387550
  2ec650:	00000a68 	.word	0x00000a68
