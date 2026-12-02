/* _ZN4Data13ActorMeleeHitD0Ev
 * Data::ActorMeleeHit::~ActorMeleeHit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66803
 * Address: 0x002f5839  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeHit
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66803
 * Status: analysis listing
 */

002f5838 <_ZN4Data13ActorMeleeHitD0Ev>:
  2f5838:	b510      	push	{r4, lr}
  2f583a:	4b08      	ldr	r3, [pc, #32]	(2f585c <_ZN4Data13ActorMeleeHitD0Ev+0x24>)
  2f583c:	4a08      	ldr	r2, [pc, #32]	(2f5860 <_ZN4Data13ActorMeleeHitD0Ev+0x28>)
  2f583e:	1c04      	adds	r4, r0, #0
  2f5840:	447b      	add	r3, pc
  2f5842:	589a      	ldr	r2, [r3, r2]
  2f5844:	3208      	adds	r2, #8
  2f5846:	6002      	str	r2, [r0, #0]
  2f5848:	68c0      	ldr	r0, [r0, #12]
  2f584a:	2800      	cmp	r0, #0
  2f584c:	d001      	beq.n	2f5852 <_ZN4Data13ActorMeleeHitD0Ev+0x1a>
  2f584e:	f78b fde3 	bl	281418 <_ZdaPv>
  2f5852:	1c20      	adds	r0, r4, #0
  2f5854:	f78b fde6 	bl	281424 <_ZdlPv>
  2f5858:	1c20      	adds	r0, r4, #0
  2f585a:	bd10      	pop	{r4, pc}
  2f585c:	0037e344 	.word	0x0037e344
  2f5860:	00003464 	.word	0x00003464
