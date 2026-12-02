/* _ZN10PhysicInfo5ResetEP7b2World
 * PhysicInfo::Reset(b2World*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72435
 * Address: 0x002a50c9  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicInfo; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72435
 * Status: analysis listing
 */

002a50c8 <_ZN10PhysicInfo5ResetEP7b2World>:
  2a50c8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2a50ca:	4657      	mov	r7, sl
  2a50cc:	4646      	mov	r6, r8
  2a50ce:	b4c0      	push	{r6, r7}
  2a50d0:	4c30      	ldr	r4, [pc, #192]	(2a5194 <_ZN10PhysicInfo5ResetEP7b2World+0xcc>)
  2a50d2:	468a      	mov	sl, r1
  2a50d4:	2534      	movs	r5, #52
  2a50d6:	2100      	movs	r1, #0
  2a50d8:	2201      	movs	r2, #1
  2a50da:	4252      	negs	r2, r2
  2a50dc:	5541      	strb	r1, [r0, r5]
  2a50de:	2550      	movs	r5, #80
  2a50e0:	5342      	strh	r2, [r0, r5]
  2a50e2:	2552      	movs	r5, #82
  2a50e4:	5344      	strh	r4, [r0, r5]
  2a50e6:	8044      	strh	r4, [r0, #2]
  2a50e8:	2454      	movs	r4, #84
  2a50ea:	5302      	strh	r2, [r0, r4]
  2a50ec:	2501      	movs	r5, #1
  2a50ee:	2456      	movs	r4, #86
  2a50f0:	5305      	strh	r5, [r0, r4]
  2a50f2:	2458      	movs	r4, #88
  2a50f4:	8002      	strh	r2, [r0, #0]
  2a50f6:	5501      	strb	r1, [r0, r4]
  2a50f8:	2201      	movs	r2, #1
  2a50fa:	248c      	movs	r4, #140
  2a50fc:	5502      	strb	r2, [r0, r4]
  2a50fe:	248d      	movs	r4, #141
  2a5100:	5502      	strb	r2, [r0, r4]
  2a5102:	4c25      	ldr	r4, [pc, #148]	(2a5198 <_ZN10PhysicInfo5ResetEP7b2World+0xd0>)
  2a5104:	2290      	movs	r2, #144
  2a5106:	2300      	movs	r3, #0
  2a5108:	5084      	str	r4, [r0, r2]
  2a510a:	4c24      	ldr	r4, [pc, #144]	(2a519c <_ZN10PhysicInfo5ResetEP7b2World+0xd4>)
  2a510c:	2294      	movs	r2, #148
  2a510e:	6043      	str	r3, [r0, #4]
  2a5110:	5084      	str	r4, [r0, r2]
  2a5112:	22a4      	movs	r2, #164
  2a5114:	5083      	str	r3, [r0, r2]
  2a5116:	22a8      	movs	r2, #168
  2a5118:	5083      	str	r3, [r0, r2]
  2a511a:	22ac      	movs	r2, #172
  2a511c:	5083      	str	r3, [r0, r2]
  2a511e:	22c8      	movs	r2, #200
  2a5120:	5481      	strb	r1, [r0, r2]
  2a5122:	2298      	movs	r2, #152
  2a5124:	5083      	str	r3, [r0, r2]
  2a5126:	229c      	movs	r2, #156
  2a5128:	5083      	str	r3, [r0, r2]
  2a512a:	22a0      	movs	r2, #160
  2a512c:	6083      	str	r3, [r0, #8]
  2a512e:	60c3      	str	r3, [r0, #12]
  2a5130:	6103      	str	r3, [r0, #16]
  2a5132:	6143      	str	r3, [r0, #20]
  2a5134:	6183      	str	r3, [r0, #24]
  2a5136:	61c3      	str	r3, [r0, #28]
  2a5138:	6203      	str	r3, [r0, #32]
  2a513a:	6243      	str	r3, [r0, #36]
  2a513c:	6283      	str	r3, [r0, #40]
  2a513e:	62c3      	str	r3, [r0, #44]
  2a5140:	6303      	str	r3, [r0, #48]
  2a5142:	6443      	str	r3, [r0, #68]
  2a5144:	6483      	str	r3, [r0, #72]
  2a5146:	64c3      	str	r3, [r0, #76]
  2a5148:	5083      	str	r3, [r0, r2]
  2a514a:	4652      	mov	r2, sl
  2a514c:	2a00      	cmp	r2, #0
  2a514e:	d01d      	beq.n	2a518c <_ZN10PhysicInfo5ResetEP7b2World+0xc4>
  2a5150:	1c04      	adds	r4, r0, #0
  2a5152:	2600      	movs	r6, #0
  2a5154:	345c      	adds	r4, #92
  2a5156:	2790      	movs	r7, #144
  2a5158:	46b0      	mov	r8, r6
  2a515a:	6821      	ldr	r1, [r4, #0]
  2a515c:	2900      	cmp	r1, #0
  2a515e:	d011      	beq.n	2a5184 <_ZN10PhysicInfo5ResetEP7b2World+0xbc>
  2a5160:	59cd      	ldr	r5, [r1, r7]
  2a5162:	2d00      	cmp	r5, #0
  2a5164:	d009      	beq.n	2a517a <_ZN10PhysicInfo5ResetEP7b2World+0xb2>
  2a5166:	1c28      	adds	r0, r5, #0
  2a5168:	f7e9 fb14 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  2a516c:	1c28      	adds	r0, r5, #0
  2a516e:	f7ea fa23 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  2a5172:	6823      	ldr	r3, [r4, #0]
  2a5174:	4642      	mov	r2, r8
  2a5176:	51da      	str	r2, [r3, r7]
  2a5178:	6821      	ldr	r1, [r4, #0]
  2a517a:	4650      	mov	r0, sl
  2a517c:	f2c7 fcf0 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  2a5180:	4643      	mov	r3, r8
  2a5182:	6023      	str	r3, [r4, #0]
  2a5184:	3601      	adds	r6, #1
  2a5186:	3404      	adds	r4, #4
  2a5188:	2e0c      	cmp	r6, #12
  2a518a:	d1e6      	bne.n	2a515a <_ZN10PhysicInfo5ResetEP7b2World+0x92>
  2a518c:	bc0c      	pop	{r2, r3}
  2a518e:	4690      	mov	r8, r2
  2a5190:	469a      	mov	sl, r3
  2a5192:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2a5194:	00005ffd 	.word	0x00005ffd
  2a5198:	c97423f0 	.word	0xc97423f0
  2a519c:	497423f0 	.word	0x497423f0
