/* _ZN7Vehicle13_processBrakeEi
 * Vehicle::_processBrake(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63810
 * Address: 0x00347609  Size: 0xb0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63810
 * Status: analysis listing
 */

00347608 <_ZN7Vehicle13_processBrakeEi>:
  347608:	b570      	push	{r4, r5, r6, lr}
  34760a:	4e29      	ldr	r6, [pc, #164]	(3476b0 <_ZN7Vehicle13_processBrakeEi+0xa8>)
  34760c:	25d8      	movs	r5, #216
  34760e:	006d      	lsls	r5, r5, #1
  347610:	1c04      	adds	r4, r0, #0
  347612:	1c31      	adds	r1, r6, #0
  347614:	5940      	ldr	r0, [r0, r5]
  347616:	f737 eae4 	blx	27ebe0 <_stack+0x1febe0>
  34761a:	2800      	cmp	r0, #0
  34761c:	d000      	beq.n	347620 <_ZN7Vehicle13_processBrakeEi+0x18>
  34761e:	5166      	str	r6, [r4, r5]
  347620:	6e63      	ldr	r3, [r4, #100]
  347622:	2b01      	cmp	r3, #1
  347624:	d036      	beq.n	347694 <_ZN7Vehicle13_processBrakeEi+0x8c>
  347626:	23a0      	movs	r3, #160
  347628:	009b      	lsls	r3, r3, #2
  34762a:	58e0      	ldr	r0, [r4, r3]
  34762c:	2800      	cmp	r0, #0
  34762e:	d020      	beq.n	347672 <_ZN7Vehicle13_processBrakeEi+0x6a>
  347630:	f7c4 ff1e 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  347634:	2800      	cmp	r0, #0
  347636:	d01c      	beq.n	347672 <_ZN7Vehicle13_processBrakeEi+0x6a>
  347638:	23c0      	movs	r3, #192
  34763a:	005b      	lsls	r3, r3, #1
  34763c:	58e3      	ldr	r3, [r4, r3]
  34763e:	065a      	lsls	r2, r3, #25
  347640:	d421      	bmi.n	347686 <_ZN7Vehicle13_processBrakeEi+0x7e>
  347642:	2390      	movs	r3, #144
  347644:	58e0      	ldr	r0, [r4, r3]
  347646:	2380      	movs	r3, #128
  347648:	061b      	lsls	r3, r3, #24
  34764a:	18c0      	adds	r0, r0, r3
  34764c:	23c8      	movs	r3, #200
  34764e:	005b      	lsls	r3, r3, #1
  347650:	58e1      	ldr	r1, [r4, r3]
  347652:	f737 ed9c 	blx	27f18c <_stack+0x1ff18c>
  347656:	2394      	movs	r3, #148
  347658:	009b      	lsls	r3, r3, #2
  34765a:	58e3      	ldr	r3, [r4, r3]
  34765c:	25d6      	movs	r5, #214
  34765e:	006d      	lsls	r5, r5, #1
  347660:	5160      	str	r0, [r4, r5]
  347662:	881a      	ldrh	r2, [r3, #0]
  347664:	2108      	movs	r1, #8
  347666:	438a      	bics	r2, r1
  347668:	801a      	strh	r2, [r3, #0]
  34766a:	2100      	movs	r1, #0
  34766c:	228c      	movs	r2, #140
  34766e:	5099      	str	r1, [r3, r2]
  347670:	e009      	b.n	347686 <_ZN7Vehicle13_processBrakeEi+0x7e>
  347672:	4b10      	ldr	r3, [pc, #64]	(3476b4 <_ZN7Vehicle13_processBrakeEi+0xac>)
  347674:	5ce3      	ldrb	r3, [r4, r3]
  347676:	07da      	lsls	r2, r3, #31
  347678:	d506      	bpl.n	347688 <_ZN7Vehicle13_processBrakeEi+0x80>
  34767a:	23c0      	movs	r3, #192
  34767c:	005b      	lsls	r3, r3, #1
  34767e:	58e1      	ldr	r1, [r4, r3]
  347680:	2202      	movs	r2, #2
  347682:	430a      	orrs	r2, r1
  347684:	50e2      	str	r2, [r4, r3]
  347686:	bd70      	pop	{r4, r5, r6, pc}
  347688:	6822      	ldr	r2, [r4, #0]
  34768a:	23a4      	movs	r3, #164
  34768c:	1c20      	adds	r0, r4, #0
  34768e:	58d3      	ldr	r3, [r2, r3]
  347690:	4798      	blx	r3
  347692:	e7f2      	b.n	34767a <_ZN7Vehicle13_processBrakeEi+0x72>
  347694:	2394      	movs	r3, #148
  347696:	58e0      	ldr	r0, [r4, r3]
  347698:	2280      	movs	r2, #128
  34769a:	23c8      	movs	r3, #200
  34769c:	0612      	lsls	r2, r2, #24
  34769e:	005b      	lsls	r3, r3, #1
  3476a0:	1880      	adds	r0, r0, r2
  3476a2:	58e1      	ldr	r1, [r4, r3]
  3476a4:	f737 ed72 	blx	27f18c <_stack+0x1ff18c>
  3476a8:	25d6      	movs	r5, #214
  3476aa:	006d      	lsls	r5, r5, #1
  3476ac:	5160      	str	r0, [r4, r5]
  3476ae:	e7ea      	b.n	347686 <_ZN7Vehicle13_processBrakeEi+0x7e>
  3476b0:	42a00000 	.word	0x42a00000
  3476b4:	00000225 	.word	0x00000225
