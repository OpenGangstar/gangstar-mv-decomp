/* _ZN16PhysicAttributes17ResetPlaneGroundsEv
 * PhysicAttributes::ResetPlaneGrounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50058
 * Address: 0x002a35d5  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50058
 * Status: analysis listing
 */

002a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>:
  2a35d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a35d6:	4657      	mov	r7, sl
  2a35d8:	4646      	mov	r6, r8
  2a35da:	b4c0      	push	{r6, r7}
  2a35dc:	6b43      	ldr	r3, [r0, #52]
  2a35de:	2b00      	cmp	r3, #0
  2a35e0:	dd1f      	ble.n	2a3622 <_ZN16PhysicAttributes17ResetPlaneGroundsEv+0x4e>
  2a35e2:	4a17      	ldr	r2, [pc, #92]	(2a3640 <_ZN16PhysicAttributes17ResetPlaneGroundsEv+0x6c>)
  2a35e4:	4d17      	ldr	r5, [pc, #92]	(2a3644 <_ZN16PhysicAttributes17ResetPlaneGroundsEv+0x70>)
  2a35e6:	2300      	movs	r3, #0
  2a35e8:	4690      	mov	r8, r2
  2a35ea:	22ac      	movs	r2, #172
  2a35ec:	2400      	movs	r4, #0
  2a35ee:	46ac      	mov	ip, r5
  2a35f0:	27a4      	movs	r7, #164
  2a35f2:	2100      	movs	r1, #0
  2a35f4:	26a8      	movs	r6, #168
  2a35f6:	4692      	mov	sl, r2
  2a35f8:	6b02      	ldr	r2, [r0, #48]
  2a35fa:	4645      	mov	r5, r8
  2a35fc:	3401      	adds	r4, #1
  2a35fe:	18d2      	adds	r2, r2, r3
  2a3600:	3290      	adds	r2, #144
  2a3602:	6015      	str	r5, [r2, #0]
  2a3604:	6b02      	ldr	r2, [r0, #48]
  2a3606:	4665      	mov	r5, ip
  2a3608:	18d2      	adds	r2, r2, r3
  2a360a:	3294      	adds	r2, #148
  2a360c:	6015      	str	r5, [r2, #0]
  2a360e:	6b02      	ldr	r2, [r0, #48]
  2a3610:	4655      	mov	r5, sl
  2a3612:	18d2      	adds	r2, r2, r3
  2a3614:	51d1      	str	r1, [r2, r7]
  2a3616:	5191      	str	r1, [r2, r6]
  2a3618:	5151      	str	r1, [r2, r5]
  2a361a:	6b42      	ldr	r2, [r0, #52]
  2a361c:	33d0      	adds	r3, #208
  2a361e:	42a2      	cmp	r2, r4
  2a3620:	dcea      	bgt.n	2a35f8 <_ZN16PhysicAttributes17ResetPlaneGroundsEv+0x24>
  2a3622:	4b07      	ldr	r3, [pc, #28]	(2a3640 <_ZN16PhysicAttributes17ResetPlaneGroundsEv+0x6c>)
  2a3624:	22fe      	movs	r2, #254
  2a3626:	0592      	lsls	r2, r2, #22
  2a3628:	60c3      	str	r3, [r0, #12]
  2a362a:	4b06      	ldr	r3, [pc, #24]	(2a3644 <_ZN16PhysicAttributes17ResetPlaneGroundsEv+0x70>)
  2a362c:	61c2      	str	r2, [r0, #28]
  2a362e:	6103      	str	r3, [r0, #16]
  2a3630:	2300      	movs	r3, #0
  2a3632:	6143      	str	r3, [r0, #20]
  2a3634:	6183      	str	r3, [r0, #24]
  2a3636:	6083      	str	r3, [r0, #8]
  2a3638:	bc0c      	pop	{r2, r3}
  2a363a:	4690      	mov	r8, r2
  2a363c:	469a      	mov	sl, r3
  2a363e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a3640:	c97423f0 	.word	0xc97423f0
  2a3644:	497423f0 	.word	0x497423f0
