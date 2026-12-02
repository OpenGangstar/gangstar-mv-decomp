/* _ZN7Vehicle6_pitchEf
 * Vehicle::_pitch(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58247
 * Address: 0x003486b9  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58247
 * Status: analysis listing
 */

003486b8 <_ZN7Vehicle6_pitchEf>:
  3486b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3486ba:	4647      	mov	r7, r8
  3486bc:	b480      	push	{r7}
  3486be:	233c      	movs	r3, #60
  3486c0:	b088      	sub	sp, #32
  3486c2:	181b      	adds	r3, r3, r0
  3486c4:	1c07      	adds	r7, r0, #0
  3486c6:	1c08      	adds	r0, r1, #0
  3486c8:	4910      	ldr	r1, [pc, #64]	(34870c <_ZN7Vehicle6_pitchEf+0x54>)
  3486ca:	4698      	mov	r8, r3
  3486cc:	f736 ed5e 	blx	27f18c <_stack+0x1ff18c>
  3486d0:	f736 eb04 	blx	27ecdc <_stack+0x1fecdc>
  3486d4:	2400      	movs	r4, #0
  3486d6:	1c05      	adds	r5, r0, #0
  3486d8:	ab05      	add	r3, sp, #20
  3486da:	605c      	str	r4, [r3, #4]
  3486dc:	609c      	str	r4, [r3, #8]
  3486de:	4640      	mov	r0, r8
  3486e0:	1c2a      	adds	r2, r5, #0
  3486e2:	9300      	str	r3, [sp, #0]
  3486e4:	1c0b      	adds	r3, r1, #0
  3486e6:	1c0e      	adds	r6, r1, #0
  3486e8:	9405      	str	r4, [sp, #20]
  3486ea:	f7f5 ff85 	bl	33e5f8 <_ZN6glitch4core8vector3dIfE10rotateYZByEdRKS2_>
  3486ee:	ab02      	add	r3, sp, #8
  3486f0:	1c38      	adds	r0, r7, #0
  3486f2:	605c      	str	r4, [r3, #4]
  3486f4:	609c      	str	r4, [r3, #8]
  3486f6:	1c2a      	adds	r2, r5, #0
  3486f8:	9300      	str	r3, [sp, #0]
  3486fa:	3054      	adds	r0, #84
  3486fc:	1c33      	adds	r3, r6, #0
  3486fe:	9402      	str	r4, [sp, #8]
  348700:	f7f5 ff7a 	bl	33e5f8 <_ZN6glitch4core8vector3dIfE10rotateYZByEdRKS2_>
  348704:	b008      	add	sp, #32
  348706:	bc04      	pop	{r2}
  348708:	4690      	mov	r8, r2
  34870a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34870c:	42652ee0 	.word	0x42652ee0
