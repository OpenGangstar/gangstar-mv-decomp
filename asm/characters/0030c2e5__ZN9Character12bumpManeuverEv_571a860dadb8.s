/* _ZN9Character12bumpManeuverEv
 * Character::bumpManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58703
 * Address: 0x0030c2e5  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58703
 * Status: analysis listing
 */

0030c2e4 <_ZN9Character12bumpManeuverEv>:
  30c2e4:	b530      	push	{r4, r5, lr}
  30c2e6:	4b0e      	ldr	r3, [pc, #56]	(30c320 <_ZN9Character12bumpManeuverEv+0x3c>)
  30c2e8:	b085      	sub	sp, #20
  30c2ea:	ad01      	add	r5, sp, #4
  30c2ec:	58c1      	ldr	r1, [r0, r3]
  30c2ee:	1c04      	adds	r4, r0, #0
  30c2f0:	1c28      	adds	r0, r5, #0
  30c2f2:	680b      	ldr	r3, [r1, #0]
  30c2f4:	6ddb      	ldr	r3, [r3, #92]
  30c2f6:	4798      	blx	r3
  30c2f8:	9a01      	ldr	r2, [sp, #4]
  30c2fa:	4b0a      	ldr	r3, [pc, #40]	(30c324 <_ZN9Character12bumpManeuverEv+0x40>)
  30c2fc:	50e2      	str	r2, [r4, r3]
  30c2fe:	686a      	ldr	r2, [r5, #4]
  30c300:	23a3      	movs	r3, #163
  30c302:	00db      	lsls	r3, r3, #3
  30c304:	50e2      	str	r2, [r4, r3]
  30c306:	4b08      	ldr	r3, [pc, #32]	(30c328 <_ZN9Character12bumpManeuverEv+0x44>)
  30c308:	68aa      	ldr	r2, [r5, #8]
  30c30a:	50e2      	str	r2, [r4, r3]
  30c30c:	3368      	adds	r3, #104
  30c30e:	58e3      	ldr	r3, [r4, r3]
  30c310:	065a      	lsls	r2, r3, #25
  30c312:	d502      	bpl.n	30c31a <_ZN9Character12bumpManeuverEv+0x36>
  30c314:	4b05      	ldr	r3, [pc, #20]	(30c32c <_ZN9Character12bumpManeuverEv+0x48>)
  30c316:	2204      	movs	r2, #4
  30c318:	50e2      	str	r2, [r4, r3]
  30c31a:	b005      	add	sp, #20
  30c31c:	bd30      	pop	{r4, r5, pc}
  30c31e:	46c0      	nop			(mov r8, r8)
  30c320:	0000064c 	.word	0x0000064c
  30c324:	00000514 	.word	0x00000514
  30c328:	0000051c 	.word	0x0000051c
  30c32c:	0000049c 	.word	0x0000049c
