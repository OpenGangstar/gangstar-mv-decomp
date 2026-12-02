/* _ZN5GSIGP4dtorEPK12StateMachine
 * GSIGP::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70403
 * Address: 0x0029a3d1  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSIGP
 * Source file candidate: GSIGP.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70403
 * Status: analysis listing
 */

0029a3d0 <_ZN5GSIGP4dtorEPK12StateMachine>:
  29a3d0:	b570      	push	{r4, r5, r6, lr}
  29a3d2:	4c0a      	ldr	r4, [pc, #40]	(29a3fc <_ZN5GSIGP4dtorEPK12StateMachine+0x2c>)
  29a3d4:	4b0a      	ldr	r3, [pc, #40]	(29a400 <_ZN5GSIGP4dtorEPK12StateMachine+0x30>)
  29a3d6:	447c      	add	r4, pc
  29a3d8:	58e5      	ldr	r5, [r4, r3]
  29a3da:	6828      	ldr	r0, [r5, #0]
  29a3dc:	2800      	cmp	r0, #0
  29a3de:	d00c      	beq.n	29a3fa <_ZN5GSIGP4dtorEPK12StateMachine+0x2a>
  29a3e0:	f2de ed7c 	blx	578edc <_ZN5IGPAD10IGP_deInitEv>
  29a3e4:	6828      	ldr	r0, [r5, #0]
  29a3e6:	f2de ecdc 	blx	578da0 <_ZN5IGPAD11IGP_releaseEv>
  29a3ea:	4a06      	ldr	r2, [pc, #24]	(29a404 <_ZN5GSIGP4dtorEPK12StateMachine+0x34>)
  29a3ec:	2300      	movs	r3, #0
  29a3ee:	602b      	str	r3, [r5, #0]
  29a3f0:	58a2      	ldr	r2, [r4, r2]
  29a3f2:	7013      	strb	r3, [r2, #0]
  29a3f4:	4a04      	ldr	r2, [pc, #16]	(29a408 <_ZN5GSIGP4dtorEPK12StateMachine+0x38>)
  29a3f6:	58a2      	ldr	r2, [r4, r2]
  29a3f8:	7013      	strb	r3, [r2, #0]
  29a3fa:	bd70      	pop	{r4, r5, r6, pc}
  29a3fc:	003d97ae 	.word	0x003d97ae
  29a400:	00003108 	.word	0x00003108
  29a404:	000021fc 	.word	0x000021fc
  29a408:	00002df0 	.word	0x00002df0
