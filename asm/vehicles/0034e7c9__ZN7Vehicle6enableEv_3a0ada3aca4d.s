/* _ZN7Vehicle6enableEv
 * Vehicle::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57697
 * Address: 0x0034e7c9  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57697
 * Status: analysis listing
 */

0034e7c8 <_ZN7Vehicle6enableEv>:
  34e7c8:	b570      	push	{r4, r5, r6, lr}
  34e7ca:	1c04      	adds	r4, r0, #0
  34e7cc:	f750 ffa8 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  34e7d0:	1c05      	adds	r5, r0, #0
  34e7d2:	1c20      	adds	r0, r4, #0
  34e7d4:	f753 fa1a 	bl	2a1c0c <_ZN11LevelObject6enableEv>
  34e7d8:	23c0      	movs	r3, #192
  34e7da:	005b      	lsls	r3, r3, #1
  34e7dc:	58e1      	ldr	r1, [r4, r3]
  34e7de:	4a10      	ldr	r2, [pc, #64]	(34e820 <_ZN7Vehicle6enableEv+0x58>)
  34e7e0:	400a      	ands	r2, r1
  34e7e2:	50e2      	str	r2, [r4, r3]
  34e7e4:	2d00      	cmp	r5, #0
  34e7e6:	d008      	beq.n	34e7fa <_ZN7Vehicle6enableEv+0x32>
  34e7e8:	1c20      	adds	r0, r4, #0
  34e7ea:	2100      	movs	r1, #0
  34e7ec:	f7ff fdb8 	bl	34e360 <_ZN7Vehicle6repairEb>
  34e7f0:	2387      	movs	r3, #135
  34e7f2:	009b      	lsls	r3, r3, #2
  34e7f4:	2200      	movs	r2, #0
  34e7f6:	54e2      	strb	r2, [r4, r3]
  34e7f8:	bd70      	pop	{r4, r5, r6, pc}
  34e7fa:	6822      	ldr	r2, [r4, #0]
  34e7fc:	23b0      	movs	r3, #176
  34e7fe:	1c20      	adds	r0, r4, #0
  34e800:	58d3      	ldr	r3, [r2, r3]
  34e802:	4798      	blx	r3
  34e804:	239c      	movs	r3, #156
  34e806:	009b      	lsls	r3, r3, #2
  34e808:	58e0      	ldr	r0, [r4, r3]
  34e80a:	2800      	cmp	r0, #0
  34e80c:	d003      	beq.n	34e816 <_ZN7Vehicle6enableEv+0x4e>
  34e80e:	6803      	ldr	r3, [r0, #0]
  34e810:	2101      	movs	r1, #1
  34e812:	6c9b      	ldr	r3, [r3, #72]
  34e814:	4798      	blx	r3
  34e816:	88a2      	ldrh	r2, [r4, #4]
  34e818:	2304      	movs	r3, #4
  34e81a:	4313      	orrs	r3, r2
  34e81c:	80a3      	strh	r3, [r4, #4]
  34e81e:	e7e3      	b.n	34e7e8 <_ZN7Vehicle6enableEv+0x20>
  34e820:	efffffff 	.word	0xefffffff
