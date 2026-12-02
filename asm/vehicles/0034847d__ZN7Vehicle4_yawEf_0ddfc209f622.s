/* _ZN7Vehicle4_yawEf
 * Vehicle::_yaw(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66244
 * Address: 0x0034847d  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66244
 * Status: analysis listing
 */

0034847c <_ZN7Vehicle4_yawEf>:
  34847c:	b5f0      	push	{r4, r5, r6, r7, lr}
  34847e:	4647      	mov	r7, r8
  348480:	b480      	push	{r7}
  348482:	233c      	movs	r3, #60
  348484:	b088      	sub	sp, #32
  348486:	181b      	adds	r3, r3, r0
  348488:	1c07      	adds	r7, r0, #0
  34848a:	1c08      	adds	r0, r1, #0
  34848c:	4910      	ldr	r1, [pc, #64]	(3484d0 <_ZN7Vehicle4_yawEf+0x54>)
  34848e:	4698      	mov	r8, r3
  348490:	f736 ee7c 	blx	27f18c <_stack+0x1ff18c>
  348494:	f736 ec22 	blx	27ecdc <_stack+0x1fecdc>
  348498:	2400      	movs	r4, #0
  34849a:	1c05      	adds	r5, r0, #0
  34849c:	ab05      	add	r3, sp, #20
  34849e:	605c      	str	r4, [r3, #4]
  3484a0:	609c      	str	r4, [r3, #8]
  3484a2:	4640      	mov	r0, r8
  3484a4:	1c2a      	adds	r2, r5, #0
  3484a6:	9300      	str	r3, [sp, #0]
  3484a8:	1c0b      	adds	r3, r1, #0
  3484aa:	1c0e      	adds	r6, r1, #0
  3484ac:	9405      	str	r4, [sp, #20]
  3484ae:	f7dd fa93 	bl	3259d8 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  3484b2:	ab02      	add	r3, sp, #8
  3484b4:	1c38      	adds	r0, r7, #0
  3484b6:	605c      	str	r4, [r3, #4]
  3484b8:	609c      	str	r4, [r3, #8]
  3484ba:	1c2a      	adds	r2, r5, #0
  3484bc:	9300      	str	r3, [sp, #0]
  3484be:	3048      	adds	r0, #72
  3484c0:	1c33      	adds	r3, r6, #0
  3484c2:	9402      	str	r4, [sp, #8]
  3484c4:	f7dd fa88 	bl	3259d8 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  3484c8:	b008      	add	sp, #32
  3484ca:	bc04      	pop	{r2}
  3484cc:	4690      	mov	r8, r2
  3484ce:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3484d0:	42652ee0 	.word	0x42652ee0
