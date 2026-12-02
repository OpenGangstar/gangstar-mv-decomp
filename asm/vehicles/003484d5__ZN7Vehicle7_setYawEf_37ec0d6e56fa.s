/* _ZN7Vehicle7_setYawEf
 * Vehicle::_setYaw(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58036
 * Address: 0x003484d5  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58036
 * Status: analysis listing
 */

003484d4 <_ZN7Vehicle7_setYawEf>:
  3484d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3484d6:	4647      	mov	r7, r8
  3484d8:	b480      	push	{r7}
  3484da:	4b17      	ldr	r3, [pc, #92]	(348538 <_ZN7Vehicle7_setYawEf+0x64>)
  3484dc:	2400      	movs	r4, #0
  3484de:	b088      	sub	sp, #32
  3484e0:	6403      	str	r3, [r0, #64]
  3484e2:	6483      	str	r3, [r0, #72]
  3484e4:	233c      	movs	r3, #60
  3484e6:	181b      	adds	r3, r3, r0
  3484e8:	1c05      	adds	r5, r0, #0
  3484ea:	63c4      	str	r4, [r0, #60]
  3484ec:	6444      	str	r4, [r0, #68]
  3484ee:	64c4      	str	r4, [r0, #76]
  3484f0:	6504      	str	r4, [r0, #80]
  3484f2:	1c08      	adds	r0, r1, #0
  3484f4:	4911      	ldr	r1, [pc, #68]	(34853c <_ZN7Vehicle7_setYawEf+0x68>)
  3484f6:	4698      	mov	r8, r3
  3484f8:	f736 ee48 	blx	27f18c <_stack+0x1ff18c>
  3484fc:	f736 ebee 	blx	27ecdc <_stack+0x1fecdc>
  348500:	ab05      	add	r3, sp, #20
  348502:	1c06      	adds	r6, r0, #0
  348504:	605c      	str	r4, [r3, #4]
  348506:	609c      	str	r4, [r3, #8]
  348508:	4640      	mov	r0, r8
  34850a:	1c32      	adds	r2, r6, #0
  34850c:	9300      	str	r3, [sp, #0]
  34850e:	1c0b      	adds	r3, r1, #0
  348510:	1c0f      	adds	r7, r1, #0
  348512:	9405      	str	r4, [sp, #20]
  348514:	f7dd fa60 	bl	3259d8 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  348518:	ab02      	add	r3, sp, #8
  34851a:	1c28      	adds	r0, r5, #0
  34851c:	605c      	str	r4, [r3, #4]
  34851e:	609c      	str	r4, [r3, #8]
  348520:	1c32      	adds	r2, r6, #0
  348522:	9300      	str	r3, [sp, #0]
  348524:	3048      	adds	r0, #72
  348526:	1c3b      	adds	r3, r7, #0
  348528:	9402      	str	r4, [sp, #8]
  34852a:	f7dd fa55 	bl	3259d8 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  34852e:	b008      	add	sp, #32
  348530:	bc04      	pop	{r2}
  348532:	4690      	mov	r8, r2
  348534:	bdf0      	pop	{r4, r5, r6, r7, pc}
  348536:	46c0      	nop			(mov r8, r8)
  348538:	bf800000 	.word	0xbf800000
  34853c:	c2652ee0 	.word	0xc2652ee0
