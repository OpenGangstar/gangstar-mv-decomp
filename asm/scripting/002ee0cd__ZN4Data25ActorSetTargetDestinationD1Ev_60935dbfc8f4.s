/* _ZN4Data25ActorSetTargetDestinationD1Ev
 * Data::ActorSetTargetDestination::~ActorSetTargetDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47739
 * Address: 0x002ee0cd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetTargetDestination
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47739
 * Status: analysis listing
 */

002ee0cc <_ZN4Data25ActorSetTargetDestinationD1Ev>:
  2ee0cc:	b510      	push	{r4, lr}
  2ee0ce:	4b07      	ldr	r3, [pc, #28]	(2ee0ec <_ZN4Data25ActorSetTargetDestinationD1Ev+0x20>)
  2ee0d0:	4a07      	ldr	r2, [pc, #28]	(2ee0f0 <_ZN4Data25ActorSetTargetDestinationD1Ev+0x24>)
  2ee0d2:	1c04      	adds	r4, r0, #0
  2ee0d4:	447b      	add	r3, pc
  2ee0d6:	589a      	ldr	r2, [r3, r2]
  2ee0d8:	3208      	adds	r2, #8
  2ee0da:	6002      	str	r2, [r0, #0]
  2ee0dc:	68c0      	ldr	r0, [r0, #12]
  2ee0de:	2800      	cmp	r0, #0
  2ee0e0:	d001      	beq.n	2ee0e6 <_ZN4Data25ActorSetTargetDestinationD1Ev+0x1a>
  2ee0e2:	f793 f999 	bl	281418 <_ZdaPv>
  2ee0e6:	1c20      	adds	r0, r4, #0
  2ee0e8:	bd10      	pop	{r4, pc}
  2ee0ea:	46c0      	nop			(mov r8, r8)
  2ee0ec:	00385ab0 	.word	0x00385ab0
  2ee0f0:	00001bd0 	.word	0x00001bd0
