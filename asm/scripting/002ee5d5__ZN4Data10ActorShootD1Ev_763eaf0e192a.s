/* _ZN4Data10ActorShootD1Ev
 * Data::ActorShoot::~ActorShoot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59915
 * Address: 0x002ee5d5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorShoot
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59915
 * Status: analysis listing
 */

002ee5d4 <_ZN4Data10ActorShootD1Ev>:
  2ee5d4:	b510      	push	{r4, lr}
  2ee5d6:	4b07      	ldr	r3, [pc, #28]	(2ee5f4 <_ZN4Data10ActorShootD1Ev+0x20>)
  2ee5d8:	4a07      	ldr	r2, [pc, #28]	(2ee5f8 <_ZN4Data10ActorShootD1Ev+0x24>)
  2ee5da:	1c04      	adds	r4, r0, #0
  2ee5dc:	447b      	add	r3, pc
  2ee5de:	589a      	ldr	r2, [r3, r2]
  2ee5e0:	3208      	adds	r2, #8
  2ee5e2:	6002      	str	r2, [r0, #0]
  2ee5e4:	68c0      	ldr	r0, [r0, #12]
  2ee5e6:	2800      	cmp	r0, #0
  2ee5e8:	d001      	beq.n	2ee5ee <_ZN4Data10ActorShootD1Ev+0x1a>
  2ee5ea:	f792 ff15 	bl	281418 <_ZdaPv>
  2ee5ee:	1c20      	adds	r0, r4, #0
  2ee5f0:	bd10      	pop	{r4, pc}
  2ee5f2:	46c0      	nop			(mov r8, r8)
  2ee5f4:	003855a8 	.word	0x003855a8
  2ee5f8:	000024b0 	.word	0x000024b0
