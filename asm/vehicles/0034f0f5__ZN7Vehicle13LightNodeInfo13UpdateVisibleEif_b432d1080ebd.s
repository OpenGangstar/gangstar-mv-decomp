/* _ZN7Vehicle13LightNodeInfo13UpdateVisibleEif
 * Vehicle::LightNodeInfo::UpdateVisible(int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52172
 * Address: 0x0034f0f5  Size: 0xf4
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52172
 * Status: analysis listing
 */

0034f0f4 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif>:
  34f0f4:	b570      	push	{r4, r5, r6, lr}
  34f0f6:	1c04      	adds	r4, r0, #0
  34f0f8:	20fe      	movs	r0, #254
  34f0fa:	1c0e      	adds	r6, r1, #0
  34f0fc:	0580      	lsls	r0, r0, #22
  34f0fe:	1c11      	adds	r1, r2, #0
  34f100:	f72f ebd0 	blx	27e8a4 <_stack+0x1fe8a4>
  34f104:	4935      	ldr	r1, [pc, #212]	(34f1dc <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0xe8>)
  34f106:	f730 e842 	blx	27f18c <_stack+0x1ff18c>
  34f10a:	f72f ec44 	blx	27e994 <_stack+0x1fe994>
  34f10e:	4d34      	ldr	r5, [pc, #208]	(34f1e0 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0xec>)
  34f110:	4b34      	ldr	r3, [pc, #208]	(34f1e4 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0xf0>)
  34f112:	0102      	lsls	r2, r0, #4
  34f114:	447d      	add	r5, pc
  34f116:	58eb      	ldr	r3, [r5, r3]
  34f118:	58d1      	ldr	r1, [r2, r3]
  34f11a:	2900      	cmp	r1, #0
  34f11c:	d022      	beq.n	34f164 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x70>
  34f11e:	0100      	lsls	r0, r0, #4
  34f120:	3008      	adds	r0, #8
  34f122:	58c1      	ldr	r1, [r0, r3]
  34f124:	2900      	cmp	r1, #0
  34f126:	d043      	beq.n	34f1b0 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0xbc>
  34f128:	69a1      	ldr	r1, [r4, #24]
  34f12a:	1b8e      	subs	r6, r1, r6
  34f12c:	61a6      	str	r6, [r4, #24]
  34f12e:	2e00      	cmp	r6, #0
  34f130:	db1d      	blt.n	34f16e <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x7a>
  34f132:	7d63      	ldrb	r3, [r4, #21]
  34f134:	2501      	movs	r5, #1
  34f136:	2b00      	cmp	r3, #0
  34f138:	d103      	bne.n	34f142 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x4e>
  34f13a:	7d23      	ldrb	r3, [r4, #20]
  34f13c:	2b00      	cmp	r3, #0
  34f13e:	d129      	bne.n	34f194 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0xa0>
  34f140:	2500      	movs	r5, #0
  34f142:	69e3      	ldr	r3, [r4, #28]
  34f144:	1c5a      	adds	r2, r3, #1
  34f146:	d03c      	beq.n	34f1c2 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0xce>
  34f148:	2b00      	cmp	r3, #0
  34f14a:	d105      	bne.n	34f158 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x64>
  34f14c:	1c20      	adds	r0, r4, #0
  34f14e:	2101      	movs	r1, #1
  34f150:	1c2a      	adds	r2, r5, #0
  34f152:	f7f6 fc93 	bl	345a7c <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb>
  34f156:	bd70      	pop	{r4, r5, r6, pc}
  34f158:	1c20      	adds	r0, r4, #0
  34f15a:	1c29      	adds	r1, r5, #0
  34f15c:	2201      	movs	r2, #1
  34f15e:	f7f6 fc8d 	bl	345a7c <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb>
  34f162:	e7f8      	b.n	34f156 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x62>
  34f164:	1c20      	adds	r0, r4, #0
  34f166:	2200      	movs	r2, #0
  34f168:	f7f6 fc88 	bl	345a7c <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb>
  34f16c:	e7f3      	b.n	34f156 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x62>
  34f16e:	7d61      	ldrb	r1, [r4, #21]
  34f170:	2900      	cmp	r1, #0
  34f172:	d02f      	beq.n	34f1d4 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0xe0>
  34f174:	181b      	adds	r3, r3, r0
  34f176:	7d20      	ldrb	r0, [r4, #20]
  34f178:	685a      	ldr	r2, [r3, #4]
  34f17a:	2301      	movs	r3, #1
  34f17c:	4043      	eors	r3, r0
  34f17e:	61a2      	str	r2, [r4, #24]
  34f180:	7523      	strb	r3, [r4, #20]
  34f182:	1c0b      	adds	r3, r1, #0
  34f184:	2a00      	cmp	r2, #0
  34f186:	ddd5      	ble.n	34f134 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x40>
  34f188:	2301      	movs	r3, #1
  34f18a:	4059      	eors	r1, r3
  34f18c:	060b      	lsls	r3, r1, #24
  34f18e:	0e1b      	lsrs	r3, r3, #24
  34f190:	7563      	strb	r3, [r4, #21]
  34f192:	e7cf      	b.n	34f134 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x40>
  34f194:	6a23      	ldr	r3, [r4, #32]
  34f196:	69a2      	ldr	r2, [r4, #24]
  34f198:	411a      	asrs	r2, r3
  34f19a:	1c13      	adds	r3, r2, #0
  34f19c:	07da      	lsls	r2, r3, #31
  34f19e:	d5cf      	bpl.n	34f140 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x4c>
  34f1a0:	f730 e812 	blx	27f1c8 <_stack+0x1ff1c8>
  34f1a4:	2105      	movs	r1, #5
  34f1a6:	f72f edc4 	blx	27ed30 <_stack+0x1fed30>
  34f1aa:	3104      	adds	r1, #4
  34f1ac:	6221      	str	r1, [r4, #32]
  34f1ae:	e7c8      	b.n	34f142 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x4e>
  34f1b0:	1c20      	adds	r0, r4, #0
  34f1b2:	2101      	movs	r1, #1
  34f1b4:	2201      	movs	r2, #1
  34f1b6:	f7f6 fc61 	bl	345a7c <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb>
  34f1ba:	2301      	movs	r3, #1
  34f1bc:	425b      	negs	r3, r3
  34f1be:	61e3      	str	r3, [r4, #28]
  34f1c0:	e7c9      	b.n	34f156 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x62>
  34f1c2:	f730 e802 	blx	27f1c8 <_stack+0x1ff1c8>
  34f1c6:	0fc2      	lsrs	r2, r0, #31
  34f1c8:	1880      	adds	r0, r0, r2
  34f1ca:	2301      	movs	r3, #1
  34f1cc:	4003      	ands	r3, r0
  34f1ce:	1a9b      	subs	r3, r3, r2
  34f1d0:	61e3      	str	r3, [r4, #28]
  34f1d2:	e7b9      	b.n	34f148 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x54>
  34f1d4:	189b      	adds	r3, r3, r2
  34f1d6:	685a      	ldr	r2, [r3, #4]
  34f1d8:	61a2      	str	r2, [r4, #24]
  34f1da:	e7d2      	b.n	34f182 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x8e>
  34f1dc:	41200000 	.word	0x41200000
  34f1e0:	00324a70 	.word	0x00324a70
  34f1e4:	00003274 	.word	0x00003274
