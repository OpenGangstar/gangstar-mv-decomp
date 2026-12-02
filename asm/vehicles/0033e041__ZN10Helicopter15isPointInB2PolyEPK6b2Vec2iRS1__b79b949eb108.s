/* _ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_
 * Helicopter::isPointInB2Poly(b2Vec2 const*, int, b2Vec2 const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59966
 * Address: 0x0033e041  Size: 0x104
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59966
 * Status: analysis listing
 */

0033e040 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_>:
  33e040:	b5f0      	push	{r4, r5, r6, r7, lr}
  33e042:	465f      	mov	r7, fp
  33e044:	4656      	mov	r6, sl
  33e046:	464d      	mov	r5, r9
  33e048:	4644      	mov	r4, r8
  33e04a:	b4f0      	push	{r4, r5, r6, r7}
  33e04c:	1c1c      	adds	r4, r3, #0
  33e04e:	680b      	ldr	r3, [r1, #0]
  33e050:	b085      	sub	sp, #20
  33e052:	688d      	ldr	r5, [r1, #8]
  33e054:	4698      	mov	r8, r3
  33e056:	684b      	ldr	r3, [r1, #4]
  33e058:	68c8      	ldr	r0, [r1, #12]
  33e05a:	1c17      	adds	r7, r2, #0
  33e05c:	469a      	mov	sl, r3
  33e05e:	690b      	ldr	r3, [r1, #16]
  33e060:	9301      	str	r3, [sp, #4]
  33e062:	6949      	ldr	r1, [r1, #20]
  33e064:	9100      	str	r1, [sp, #0]
  33e066:	2a00      	cmp	r2, #0
  33e068:	dd60      	ble.n	33e12c <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xec>
  33e06a:	4651      	mov	r1, sl
  33e06c:	f740 ec1a 	blx	27e8a4 <_stack+0x1fe8a4>
  33e070:	4641      	mov	r1, r8
  33e072:	4681      	mov	r9, r0
  33e074:	1c28      	adds	r0, r5, #0
  33e076:	f740 ec16 	blx	27e8a4 <_stack+0x1fe8a4>
  33e07a:	4651      	mov	r1, sl
  33e07c:	4683      	mov	fp, r0
  33e07e:	6860      	ldr	r0, [r4, #4]
  33e080:	f740 ec10 	blx	27e8a4 <_stack+0x1fe8a4>
  33e084:	4641      	mov	r1, r8
  33e086:	1c05      	adds	r5, r0, #0
  33e088:	6820      	ldr	r0, [r4, #0]
  33e08a:	f740 ec0c 	blx	27e8a4 <_stack+0x1fe8a4>
  33e08e:	4649      	mov	r1, r9
  33e090:	f741 e87c 	blx	27f18c <_stack+0x1ff18c>
  33e094:	4659      	mov	r1, fp
  33e096:	f741 e80e 	blx	27f0b4 <_stack+0x1ff0b4>
  33e09a:	1c01      	adds	r1, r0, #0
  33e09c:	1c28      	adds	r0, r5, #0
  33e09e:	f740 ec02 	blx	27e8a4 <_stack+0x1fe8a4>
  33e0a2:	2100      	movs	r1, #0
  33e0a4:	1c06      	adds	r6, r0, #0
  33e0a6:	2400      	movs	r4, #0
  33e0a8:	f740 ebc6 	blx	27e838 <_stack+0x1fe838>
  33e0ac:	2800      	cmp	r0, #0
  33e0ae:	d000      	beq.n	33e0b2 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x72>
  33e0b0:	2401      	movs	r4, #1
  33e0b2:	0624      	lsls	r4, r4, #24
  33e0b4:	0e24      	lsrs	r4, r4, #24
  33e0b6:	1c30      	adds	r0, r6, #0
  33e0b8:	2100      	movs	r1, #0
  33e0ba:	9402      	str	r4, [sp, #8]
  33e0bc:	2400      	movs	r4, #0
  33e0be:	f740 ed90 	blx	27ebe0 <_stack+0x1febe0>
  33e0c2:	2800      	cmp	r0, #0
  33e0c4:	d13a      	bne.n	33e13c <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xfc>
  33e0c6:	0624      	lsls	r4, r4, #24
  33e0c8:	0e24      	lsrs	r4, r4, #24
  33e0ca:	9403      	str	r4, [sp, #12]
  33e0cc:	2400      	movs	r4, #0
  33e0ce:	1c30      	adds	r0, r6, #0
  33e0d0:	2100      	movs	r1, #0
  33e0d2:	f740 ea56 	blx	27e580 <_stack+0x1fe580>
  33e0d6:	2800      	cmp	r0, #0
  33e0d8:	d125      	bne.n	33e126 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xe6>
  33e0da:	4651      	mov	r1, sl
  33e0dc:	9800      	ldr	r0, [sp, #0]
  33e0de:	f740 ebe2 	blx	27e8a4 <_stack+0x1fe8a4>
  33e0e2:	4641      	mov	r1, r8
  33e0e4:	1c05      	adds	r5, r0, #0
  33e0e6:	9801      	ldr	r0, [sp, #4]
  33e0e8:	f740 ebdc 	blx	27e8a4 <_stack+0x1fe8a4>
  33e0ec:	1c01      	adds	r1, r0, #0
  33e0ee:	4648      	mov	r0, r9
  33e0f0:	f741 e84c 	blx	27f18c <_stack+0x1ff18c>
  33e0f4:	4659      	mov	r1, fp
  33e0f6:	f740 efde 	blx	27f0b4 <_stack+0x1ff0b4>
  33e0fa:	1c01      	adds	r1, r0, #0
  33e0fc:	1c28      	adds	r0, r5, #0
  33e0fe:	f740 ebd2 	blx	27e8a4 <_stack+0x1fe8a4>
  33e102:	2100      	movs	r1, #0
  33e104:	1c05      	adds	r5, r0, #0
  33e106:	f740 ed6c 	blx	27ebe0 <_stack+0x1febe0>
  33e10a:	2800      	cmp	r0, #0
  33e10c:	d002      	beq.n	33e114 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xd4>
  33e10e:	9b02      	ldr	r3, [sp, #8]
  33e110:	2b00      	cmp	r3, #0
  33e112:	d115      	bne.n	33e140 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x100>
  33e114:	1c28      	adds	r0, r5, #0
  33e116:	2100      	movs	r1, #0
  33e118:	f740 eb8e 	blx	27e838 <_stack+0x1fe838>
  33e11c:	2800      	cmp	r0, #0
  33e11e:	d002      	beq.n	33e126 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xe6>
  33e120:	9b03      	ldr	r3, [sp, #12]
  33e122:	2b00      	cmp	r3, #0
  33e124:	d10c      	bne.n	33e140 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x100>
  33e126:	3401      	adds	r4, #1
  33e128:	42a7      	cmp	r7, r4
  33e12a:	dcd0      	bgt.n	33e0ce <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x8e>
  33e12c:	2001      	movs	r0, #1
  33e12e:	b005      	add	sp, #20
  33e130:	bc3c      	pop	{r2, r3, r4, r5}
  33e132:	4690      	mov	r8, r2
  33e134:	4699      	mov	r9, r3
  33e136:	46a2      	mov	sl, r4
  33e138:	46ab      	mov	fp, r5
  33e13a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33e13c:	2401      	movs	r4, #1
  33e13e:	e7c2      	b.n	33e0c6 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x86>
  33e140:	2000      	movs	r0, #0
  33e142:	e7f4      	b.n	33e12e <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xee>
