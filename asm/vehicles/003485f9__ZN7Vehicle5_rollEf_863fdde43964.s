/* _ZN7Vehicle5_rollEf
 * Vehicle::_roll(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67587
 * Address: 0x003485f9  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67587
 * Status: analysis listing
 */

003485f8 <_ZN7Vehicle5_rollEf>:
  3485f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3485fa:	4647      	mov	r7, r8
  3485fc:	b480      	push	{r7}
  3485fe:	2348      	movs	r3, #72
  348600:	b088      	sub	sp, #32
  348602:	181b      	adds	r3, r3, r0
  348604:	1c07      	adds	r7, r0, #0
  348606:	1c08      	adds	r0, r1, #0
  348608:	4910      	ldr	r1, [pc, #64]	(34864c <_ZN7Vehicle5_rollEf+0x54>)
  34860a:	4698      	mov	r8, r3
  34860c:	f736 edbe 	blx	27f18c <_stack+0x1ff18c>
  348610:	f736 eb64 	blx	27ecdc <_stack+0x1fecdc>
  348614:	2400      	movs	r4, #0
  348616:	1c05      	adds	r5, r0, #0
  348618:	ab05      	add	r3, sp, #20
  34861a:	605c      	str	r4, [r3, #4]
  34861c:	609c      	str	r4, [r3, #8]
  34861e:	4640      	mov	r0, r8
  348620:	1c2a      	adds	r2, r5, #0
  348622:	9300      	str	r3, [sp, #0]
  348624:	1c0b      	adds	r3, r1, #0
  348626:	1c0e      	adds	r6, r1, #0
  348628:	9405      	str	r4, [sp, #20]
  34862a:	f7ff ff89 	bl	348540 <_ZN6glitch4core8vector3dIfE10rotateXZByEdRKS2_>
  34862e:	ab02      	add	r3, sp, #8
  348630:	1c38      	adds	r0, r7, #0
  348632:	605c      	str	r4, [r3, #4]
  348634:	609c      	str	r4, [r3, #8]
  348636:	1c2a      	adds	r2, r5, #0
  348638:	9300      	str	r3, [sp, #0]
  34863a:	3054      	adds	r0, #84
  34863c:	1c33      	adds	r3, r6, #0
  34863e:	9402      	str	r4, [sp, #8]
  348640:	f7ff ff7e 	bl	348540 <_ZN6glitch4core8vector3dIfE10rotateXZByEdRKS2_>
  348644:	b008      	add	sp, #32
  348646:	bc04      	pop	{r2}
  348648:	4690      	mov	r8, r2
  34864a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34864c:	42652ee0 	.word	0x42652ee0
