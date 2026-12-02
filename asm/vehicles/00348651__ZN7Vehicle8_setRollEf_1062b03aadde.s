/* _ZN7Vehicle8_setRollEf
 * Vehicle::_setRoll(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68599
 * Address: 0x00348651  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68599
 * Status: analysis listing
 */

00348650 <_ZN7Vehicle8_setRollEf>:
  348650:	b5f0      	push	{r4, r5, r6, r7, lr}
  348652:	4647      	mov	r7, r8
  348654:	b480      	push	{r7}
  348656:	23fe      	movs	r3, #254
  348658:	059b      	lsls	r3, r3, #22
  34865a:	2400      	movs	r4, #0
  34865c:	6483      	str	r3, [r0, #72]
  34865e:	65c3      	str	r3, [r0, #92]
  348660:	2348      	movs	r3, #72
  348662:	b088      	sub	sp, #32
  348664:	181b      	adds	r3, r3, r0
  348666:	1c05      	adds	r5, r0, #0
  348668:	64c4      	str	r4, [r0, #76]
  34866a:	6504      	str	r4, [r0, #80]
  34866c:	6544      	str	r4, [r0, #84]
  34866e:	6584      	str	r4, [r0, #88]
  348670:	1c08      	adds	r0, r1, #0
  348672:	4910      	ldr	r1, [pc, #64]	(3486b4 <_ZN7Vehicle8_setRollEf+0x64>)
  348674:	4698      	mov	r8, r3
  348676:	f736 ed8a 	blx	27f18c <_stack+0x1ff18c>
  34867a:	f736 eb30 	blx	27ecdc <_stack+0x1fecdc>
  34867e:	ab05      	add	r3, sp, #20
  348680:	1c06      	adds	r6, r0, #0
  348682:	605c      	str	r4, [r3, #4]
  348684:	609c      	str	r4, [r3, #8]
  348686:	4640      	mov	r0, r8
  348688:	1c32      	adds	r2, r6, #0
  34868a:	9300      	str	r3, [sp, #0]
  34868c:	1c0b      	adds	r3, r1, #0
  34868e:	1c0f      	adds	r7, r1, #0
  348690:	9405      	str	r4, [sp, #20]
  348692:	f7ff ff55 	bl	348540 <_ZN6glitch4core8vector3dIfE10rotateXZByEdRKS2_>
  348696:	ab02      	add	r3, sp, #8
  348698:	1c28      	adds	r0, r5, #0
  34869a:	605c      	str	r4, [r3, #4]
  34869c:	609c      	str	r4, [r3, #8]
  34869e:	1c32      	adds	r2, r6, #0
  3486a0:	9300      	str	r3, [sp, #0]
  3486a2:	3054      	adds	r0, #84
  3486a4:	1c3b      	adds	r3, r7, #0
  3486a6:	9402      	str	r4, [sp, #8]
  3486a8:	f7ff ff4a 	bl	348540 <_ZN6glitch4core8vector3dIfE10rotateXZByEdRKS2_>
  3486ac:	b008      	add	sp, #32
  3486ae:	bc04      	pop	{r2}
  3486b0:	4690      	mov	r8, r2
  3486b2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3486b4:	42652ee0 	.word	0x42652ee0
