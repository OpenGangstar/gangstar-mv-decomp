/* _ZN7Vehicle9_setPitchEf
 * Vehicle::_setPitch(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70253
 * Address: 0x00348711  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70253
 * Status: analysis listing
 */

00348710 <_ZN7Vehicle9_setPitchEf>:
  348710:	b5f0      	push	{r4, r5, r6, r7, lr}
  348712:	4647      	mov	r7, r8
  348714:	b480      	push	{r7}
  348716:	23fe      	movs	r3, #254
  348718:	059b      	lsls	r3, r3, #22
  34871a:	2400      	movs	r4, #0
  34871c:	6403      	str	r3, [r0, #64]
  34871e:	65c3      	str	r3, [r0, #92]
  348720:	233c      	movs	r3, #60
  348722:	b088      	sub	sp, #32
  348724:	181b      	adds	r3, r3, r0
  348726:	1c05      	adds	r5, r0, #0
  348728:	63c4      	str	r4, [r0, #60]
  34872a:	6444      	str	r4, [r0, #68]
  34872c:	6544      	str	r4, [r0, #84]
  34872e:	6584      	str	r4, [r0, #88]
  348730:	1c08      	adds	r0, r1, #0
  348732:	4910      	ldr	r1, [pc, #64]	(348774 <_ZN7Vehicle9_setPitchEf+0x64>)
  348734:	4698      	mov	r8, r3
  348736:	f736 ed2a 	blx	27f18c <_stack+0x1ff18c>
  34873a:	f736 ead0 	blx	27ecdc <_stack+0x1fecdc>
  34873e:	ab05      	add	r3, sp, #20
  348740:	1c06      	adds	r6, r0, #0
  348742:	605c      	str	r4, [r3, #4]
  348744:	609c      	str	r4, [r3, #8]
  348746:	4640      	mov	r0, r8
  348748:	1c32      	adds	r2, r6, #0
  34874a:	9300      	str	r3, [sp, #0]
  34874c:	1c0b      	adds	r3, r1, #0
  34874e:	1c0f      	adds	r7, r1, #0
  348750:	9405      	str	r4, [sp, #20]
  348752:	f7f5 ff51 	bl	33e5f8 <_ZN6glitch4core8vector3dIfE10rotateYZByEdRKS2_>
  348756:	ab02      	add	r3, sp, #8
  348758:	1c28      	adds	r0, r5, #0
  34875a:	605c      	str	r4, [r3, #4]
  34875c:	609c      	str	r4, [r3, #8]
  34875e:	1c32      	adds	r2, r6, #0
  348760:	9300      	str	r3, [sp, #0]
  348762:	3054      	adds	r0, #84
  348764:	1c3b      	adds	r3, r7, #0
  348766:	9402      	str	r4, [sp, #8]
  348768:	f7f5 ff46 	bl	33e5f8 <_ZN6glitch4core8vector3dIfE10rotateYZByEdRKS2_>
  34876c:	b008      	add	sp, #32
  34876e:	bc04      	pop	{r2}
  348770:	4690      	mov	r8, r2
  348772:	bdf0      	pop	{r4, r5, r6, r7, pc}
  348774:	42652ee0 	.word	0x42652ee0
