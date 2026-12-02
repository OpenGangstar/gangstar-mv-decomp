/* _ZN4Data13ActorMeleeHitD1Ev
 * Data::ActorMeleeHit::~ActorMeleeHit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58667
 * Address: 0x002ee2f5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeHit
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58667
 * Status: analysis listing
 */

002ee2f4 <_ZN4Data13ActorMeleeHitD1Ev>:
  2ee2f4:	b510      	push	{r4, lr}
  2ee2f6:	4b07      	ldr	r3, [pc, #28]	(2ee314 <_ZN4Data13ActorMeleeHitD1Ev+0x20>)
  2ee2f8:	4a07      	ldr	r2, [pc, #28]	(2ee318 <_ZN4Data13ActorMeleeHitD1Ev+0x24>)
  2ee2fa:	1c04      	adds	r4, r0, #0
  2ee2fc:	447b      	add	r3, pc
  2ee2fe:	589a      	ldr	r2, [r3, r2]
  2ee300:	3208      	adds	r2, #8
  2ee302:	6002      	str	r2, [r0, #0]
  2ee304:	68c0      	ldr	r0, [r0, #12]
  2ee306:	2800      	cmp	r0, #0
  2ee308:	d001      	beq.n	2ee30e <_ZN4Data13ActorMeleeHitD1Ev+0x1a>
  2ee30a:	f793 f885 	bl	281418 <_ZdaPv>
  2ee30e:	1c20      	adds	r0, r4, #0
  2ee310:	bd10      	pop	{r4, pc}
  2ee312:	46c0      	nop			(mov r8, r8)
  2ee314:	00385888 	.word	0x00385888
  2ee318:	00003464 	.word	0x00003464
