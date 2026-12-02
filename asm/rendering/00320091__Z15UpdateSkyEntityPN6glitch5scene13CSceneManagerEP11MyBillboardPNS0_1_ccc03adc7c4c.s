/* _Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE
 * UpdateSkyEntity(glitch::scene::CSceneManager*, MyBillboard*, glitch::scene::ISceneNode*, glitch::scene::CBillboardSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54770
 * Address: 0x00320091  Size: 0x138
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:UpdateSkyEntity; source-marker subsystem differs:world
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54770
 * Status: analysis listing
 */

00320090 <_Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE>:
  320090:	b5f0      	push	{r4, r5, r6, r7, lr}
  320092:	4657      	mov	r7, sl
  320094:	464e      	mov	r6, r9
  320096:	4645      	mov	r5, r8
  320098:	b4e0      	push	{r5, r6, r7}
  32009a:	b088      	sub	sp, #32
  32009c:	4680      	mov	r8, r0
  32009e:	1c0d      	adds	r5, r1, #0
  3200a0:	1c16      	adds	r6, r2, #0
  3200a2:	1c1f      	adds	r7, r3, #0
  3200a4:	2a00      	cmp	r2, #0
  3200a6:	d100      	bne.n	3200aa <_Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE+0x1a>
  3200a8:	e086      	b.n	3201b8 <_Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE+0x128>
  3200aa:	1c10      	adds	r0, r2, #0
  3200ac:	f0c9 fae0 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  3200b0:	2800      	cmp	r0, #0
  3200b2:	d100      	bne.n	3200b6 <_Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE+0x26>
  3200b4:	e080      	b.n	3201b8 <_Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE+0x128>
  3200b6:	1c30      	adds	r0, r6, #0
  3200b8:	f0c9 fada 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  3200bc:	ac03      	add	r4, sp, #12
  3200be:	1c01      	adds	r1, r0, #0
  3200c0:	1c20      	adds	r0, r4, #0
  3200c2:	f0c9 fa6d 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  3200c6:	1c30      	adds	r0, r6, #0
  3200c8:	f0c9 fad2 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  3200cc:	6802      	ldr	r2, [r0, #0]
  3200ce:	2390      	movs	r3, #144
  3200d0:	58d3      	ldr	r3, [r2, r3]
  3200d2:	4798      	blx	r3
  3200d4:	6800      	ldr	r0, [r0, #0]
  3200d6:	4681      	mov	r9, r0
  3200d8:	1c20      	adds	r0, r4, #0
  3200da:	f76f fecd 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3200de:	9803      	ldr	r0, [sp, #12]
  3200e0:	4938      	ldr	r1, [pc, #224]	(3201c4 <_Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE+0x134>)
  3200e2:	f75f e854 	blx	27f18c <_stack+0x1ff18c>
  3200e6:	4937      	ldr	r1, [pc, #220]	(3201c4 <_Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE+0x134>)
  3200e8:	9003      	str	r0, [sp, #12]
  3200ea:	6860      	ldr	r0, [r4, #4]
  3200ec:	f75f e84e 	blx	27f18c <_stack+0x1ff18c>
  3200f0:	4934      	ldr	r1, [pc, #208]	(3201c4 <_Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE+0x134>)
  3200f2:	6060      	str	r0, [r4, #4]
  3200f4:	68a0      	ldr	r0, [r4, #8]
  3200f6:	f75f e84a 	blx	27f18c <_stack+0x1ff18c>
  3200fa:	23e4      	movs	r3, #228
  3200fc:	60a0      	str	r0, [r4, #8]
  3200fe:	4642      	mov	r2, r8
  320100:	58d6      	ldr	r6, [r2, r3]
  320102:	2f00      	cmp	r7, #0
  320104:	d018      	beq.n	320138 <_Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE+0xa8>
  320106:	1d3b      	adds	r3, r7, #4
  320108:	1c18      	adds	r0, r3, #0
  32010a:	469a      	mov	sl, r3
  32010c:	f0c9 fab0 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  320110:	42b0      	cmp	r0, r6
  320112:	d008      	beq.n	320126 <_Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE+0x96>
  320114:	687b      	ldr	r3, [r7, #4]
  320116:	4650      	mov	r0, sl
  320118:	6e9b      	ldr	r3, [r3, #104]
  32011a:	4798      	blx	r3
  32011c:	6833      	ldr	r3, [r6, #0]
  32011e:	1c30      	adds	r0, r6, #0
  320120:	4651      	mov	r1, sl
  320122:	6ddb      	ldr	r3, [r3, #92]
  320124:	4798      	blx	r3
  320126:	687a      	ldr	r2, [r7, #4]
  320128:	23a4      	movs	r3, #164
  32012a:	4650      	mov	r0, sl
  32012c:	58d3      	ldr	r3, [r2, r3]
  32012e:	1c21      	adds	r1, r4, #0
  320130:	4798      	blx	r3
  320132:	23e4      	movs	r3, #228
  320134:	4642      	mov	r2, r8
  320136:	58d6      	ldr	r6, [r2, r3]
  320138:	4668      	mov	r0, sp
  32013a:	1c31      	adds	r1, r6, #0
  32013c:	466f      	mov	r7, sp
  32013e:	f0c9 fa2f 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  320142:	2d00      	cmp	r5, #0
  320144:	d038      	beq.n	3201b8 <_Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE+0x128>
  320146:	9a03      	ldr	r2, [sp, #12]
  320148:	23f8      	movs	r3, #248
  32014a:	6860      	ldr	r0, [r4, #4]
  32014c:	005b      	lsls	r3, r3, #1
  32014e:	50ea      	str	r2, [r5, r3]
  320150:	23fa      	movs	r3, #250
  320152:	68a6      	ldr	r6, [r4, #8]
  320154:	005b      	lsls	r3, r3, #1
  320156:	50e8      	str	r0, [r5, r3]
  320158:	23fc      	movs	r3, #252
  32015a:	005b      	lsls	r3, r3, #1
  32015c:	50ee      	str	r6, [r5, r3]
  32015e:	6879      	ldr	r1, [r7, #4]
  320160:	4690      	mov	r8, r2
  320162:	f75e ef3c 	blx	27efdc <_stack+0x1fefdc>
  320166:	68b9      	ldr	r1, [r7, #8]
  320168:	4682      	mov	sl, r0
  32016a:	1c30      	adds	r0, r6, #0
  32016c:	f75e ef36 	blx	27efdc <_stack+0x1fefdc>
  320170:	9900      	ldr	r1, [sp, #0]
  320172:	1c06      	adds	r6, r0, #0
  320174:	4640      	mov	r0, r8
  320176:	f75e ef32 	blx	27efdc <_stack+0x1fefdc>
  32017a:	686a      	ldr	r2, [r5, #4]
  32017c:	4653      	mov	r3, sl
  32017e:	6063      	str	r3, [r4, #4]
  320180:	60a6      	str	r6, [r4, #8]
  320182:	9003      	str	r0, [sp, #12]
  320184:	23a4      	movs	r3, #164
  320186:	58d3      	ldr	r3, [r2, r3]
  320188:	1c21      	adds	r1, r4, #0
  32018a:	1d28      	adds	r0, r5, #4
  32018c:	4798      	blx	r3
  32018e:	682b      	ldr	r3, [r5, #0]
  320190:	4648      	mov	r0, r9
  320192:	ac06      	add	r4, sp, #24
  320194:	689f      	ldr	r7, [r3, #8]
  320196:	23f6      	movs	r3, #246
  320198:	005b      	lsls	r3, r3, #1
  32019a:	58e9      	ldr	r1, [r5, r3]
  32019c:	f75e eff6 	blx	27f18c <_stack+0x1ff18c>
  3201a0:	23f4      	movs	r3, #244
  3201a2:	005b      	lsls	r3, r3, #1
  3201a4:	1c06      	adds	r6, r0, #0
  3201a6:	58e9      	ldr	r1, [r5, r3]
  3201a8:	4648      	mov	r0, r9
  3201aa:	f75e eff0 	blx	27f18c <_stack+0x1ff18c>
  3201ae:	6066      	str	r6, [r4, #4]
  3201b0:	9006      	str	r0, [sp, #24]
  3201b2:	1c21      	adds	r1, r4, #0
  3201b4:	1c28      	adds	r0, r5, #0
  3201b6:	47b8      	blx	r7
  3201b8:	b008      	add	sp, #32
  3201ba:	bc1c      	pop	{r2, r3, r4}
  3201bc:	4690      	mov	r8, r2
  3201be:	4699      	mov	r9, r3
  3201c0:	46a2      	mov	sl, r4
  3201c2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3201c4:	447a0000 	.word	0x447a0000
