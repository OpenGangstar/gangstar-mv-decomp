/* _ZN10HelicopterC2Ev
 * Helicopter::Helicopter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52248
 * Address: 0x00340fed  Size: 0x158
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52248
 * Status: analysis listing
 */

00340fec <_ZN10HelicopterC2Ev>:
  340fec:	b5f0      	push	{r4, r5, r6, r7, lr}
  340fee:	4647      	mov	r7, r8
  340ff0:	b480      	push	{r7}
  340ff2:	4e48      	ldr	r6, [pc, #288]	(341114 <_ZN10HelicopterC2Ev+0x128>)
  340ff4:	1c04      	adds	r4, r0, #0
  340ff6:	f007 ff45 	bl	348e84 <_ZN7VehicleC2Ev>
  340ffa:	4b47      	ldr	r3, [pc, #284]	(341118 <_ZN10HelicopterC2Ev+0x12c>)
  340ffc:	447e      	add	r6, pc
  340ffe:	2500      	movs	r5, #0
  341000:	58f3      	ldr	r3, [r6, r3]
  341002:	2189      	movs	r1, #137
  341004:	00c9      	lsls	r1, r1, #3
  341006:	1c1a      	adds	r2, r3, #0
  341008:	33a9      	adds	r3, #169
  34100a:	33ff      	adds	r3, #255
  34100c:	62e3      	str	r3, [r4, #44]
  34100e:	4b43      	ldr	r3, [pc, #268]	(34111c <_ZN10HelicopterC2Ev+0x130>)
  341010:	3208      	adds	r2, #8
  341012:	6022      	str	r2, [r4, #0]
  341014:	50e5      	str	r5, [r4, r3]
  341016:	4a42      	ldr	r2, [pc, #264]	(341120 <_ZN10HelicopterC2Ev+0x134>)
  341018:	2384      	movs	r3, #132
  34101a:	00db      	lsls	r3, r3, #3
  34101c:	50e5      	str	r5, [r4, r3]
  34101e:	2300      	movs	r3, #0
  341020:	50a3      	str	r3, [r4, r2]
  341022:	2285      	movs	r2, #133
  341024:	00d2      	lsls	r2, r2, #3
  341026:	50a3      	str	r3, [r4, r2]
  341028:	4a3e      	ldr	r2, [pc, #248]	(341124 <_ZN10HelicopterC2Ev+0x138>)
  34102a:	2090      	movs	r0, #144
  34102c:	0040      	lsls	r0, r0, #1
  34102e:	50a3      	str	r3, [r4, r2]
  341030:	2286      	movs	r2, #134
  341032:	00d2      	lsls	r2, r2, #3
  341034:	50a3      	str	r3, [r4, r2]
  341036:	4a3c      	ldr	r2, [pc, #240]	(341128 <_ZN10HelicopterC2Ev+0x13c>)
  341038:	50a5      	str	r5, [r4, r2]
  34103a:	2287      	movs	r2, #135
  34103c:	00d2      	lsls	r2, r2, #3
  34103e:	50a5      	str	r5, [r4, r2]
  341040:	4a3a      	ldr	r2, [pc, #232]	(34112c <_ZN10HelicopterC2Ev+0x140>)
  341042:	50a5      	str	r5, [r4, r2]
  341044:	2288      	movs	r2, #136
  341046:	00d2      	lsls	r2, r2, #3
  341048:	50a3      	str	r3, [r4, r2]
  34104a:	4a39      	ldr	r2, [pc, #228]	(341130 <_ZN10HelicopterC2Ev+0x144>)
  34104c:	50a5      	str	r5, [r4, r2]
  34104e:	2201      	movs	r2, #1
  341050:	4252      	negs	r2, r2
  341052:	5062      	str	r2, [r4, r1]
  341054:	4937      	ldr	r1, [pc, #220]	(341134 <_ZN10HelicopterC2Ev+0x148>)
  341056:	5062      	str	r2, [r4, r1]
  341058:	218a      	movs	r1, #138
  34105a:	00c9      	lsls	r1, r1, #3
  34105c:	5062      	str	r2, [r4, r1]
  34105e:	4936      	ldr	r1, [pc, #216]	(341138 <_ZN10HelicopterC2Ev+0x14c>)
  341060:	4a36      	ldr	r2, [pc, #216]	(34113c <_ZN10HelicopterC2Ev+0x150>)
  341062:	50a1      	str	r1, [r4, r2]
  341064:	22bc      	movs	r2, #188
  341066:	4936      	ldr	r1, [pc, #216]	(341140 <_ZN10HelicopterC2Ev+0x154>)
  341068:	54a3      	strb	r3, [r4, r2]
  34106a:	2201      	movs	r2, #1
  34106c:	236c      	movs	r3, #108
  34106e:	54e2      	strb	r2, [r4, r3]
  341070:	2204      	movs	r2, #4
  341072:	2384      	movs	r3, #132
  341074:	50e2      	str	r2, [r4, r3]
  341076:	1871      	adds	r1, r6, r1
  341078:	2246      	movs	r2, #70
  34107a:	2302      	movs	r3, #2
  34107c:	f740 fa50 	bl	281520 <_Z11CustomAllocjPKcii>
  341080:	2290      	movs	r2, #144
  341082:	0052      	lsls	r2, r2, #1
  341084:	1886      	adds	r6, r0, r2
  341086:	1c03      	adds	r3, r0, #0
  341088:	2200      	movs	r2, #0
  34108a:	1c19      	adds	r1, r3, #0
  34108c:	601a      	str	r2, [r3, #0]
  34108e:	605a      	str	r2, [r3, #4]
  341090:	721a      	strb	r2, [r3, #8]
  341092:	60dd      	str	r5, [r3, #12]
  341094:	611d      	str	r5, [r3, #16]
  341096:	615d      	str	r5, [r3, #20]
  341098:	619d      	str	r5, [r3, #24]
  34109a:	61dd      	str	r5, [r3, #28]
  34109c:	621d      	str	r5, [r3, #32]
  34109e:	625d      	str	r5, [r3, #36]
  3410a0:	629d      	str	r5, [r3, #40]
  3410a2:	62dd      	str	r5, [r3, #44]
  3410a4:	631d      	str	r5, [r3, #48]
  3410a6:	3134      	adds	r1, #52
  3410a8:	639d      	str	r5, [r3, #56]
  3410aa:	63dd      	str	r5, [r3, #60]
  3410ac:	641d      	str	r5, [r3, #64]
  3410ae:	645a      	str	r2, [r3, #68]
  3410b0:	3348      	adds	r3, #72
  3410b2:	700a      	strb	r2, [r1, #0]
  3410b4:	42b3      	cmp	r3, r6
  3410b6:	d1e8      	bne.n	34108a <_ZN10HelicopterC2Ev+0x9e>
  3410b8:	2388      	movs	r3, #136
  3410ba:	50e0      	str	r0, [r4, r3]
  3410bc:	2384      	movs	r3, #132
  3410be:	58e3      	ldr	r3, [r4, r3]
  3410c0:	2b00      	cmp	r3, #0
  3410c2:	dd23      	ble.n	34110c <_ZN10HelicopterC2Ev+0x120>
  3410c4:	2634      	movs	r6, #52
  3410c6:	2788      	movs	r7, #136
  3410c8:	46b0      	mov	r8, r6
  3410ca:	2100      	movs	r1, #0
  3410cc:	2200      	movs	r2, #0
  3410ce:	2300      	movs	r3, #0
  3410d0:	2684      	movs	r6, #132
  3410d2:	46bc      	mov	ip, r7
  3410d4:	e001      	b.n	3410da <_ZN10HelicopterC2Ev+0xee>
  3410d6:	4667      	mov	r7, ip
  3410d8:	59e0      	ldr	r0, [r4, r7]
  3410da:	1840      	adds	r0, r0, r1
  3410dc:	4647      	mov	r7, r8
  3410de:	6003      	str	r3, [r0, #0]
  3410e0:	6043      	str	r3, [r0, #4]
  3410e2:	7203      	strb	r3, [r0, #8]
  3410e4:	60c5      	str	r5, [r0, #12]
  3410e6:	6105      	str	r5, [r0, #16]
  3410e8:	6145      	str	r5, [r0, #20]
  3410ea:	6185      	str	r5, [r0, #24]
  3410ec:	61c5      	str	r5, [r0, #28]
  3410ee:	6205      	str	r5, [r0, #32]
  3410f0:	6245      	str	r5, [r0, #36]
  3410f2:	6285      	str	r5, [r0, #40]
  3410f4:	62c5      	str	r5, [r0, #44]
  3410f6:	6305      	str	r5, [r0, #48]
  3410f8:	55c3      	strb	r3, [r0, r7]
  3410fa:	6405      	str	r5, [r0, #64]
  3410fc:	63c5      	str	r5, [r0, #60]
  3410fe:	6385      	str	r5, [r0, #56]
  341100:	6443      	str	r3, [r0, #68]
  341102:	59a0      	ldr	r0, [r4, r6]
  341104:	3201      	adds	r2, #1
  341106:	3148      	adds	r1, #72
  341108:	4290      	cmp	r0, r2
  34110a:	dce4      	bgt.n	3410d6 <_ZN10HelicopterC2Ev+0xea>
  34110c:	1c20      	adds	r0, r4, #0
  34110e:	bc04      	pop	{r2}
  341110:	4690      	mov	r8, r2
  341112:	bdf0      	pop	{r4, r5, r6, r7, pc}
  341114:	00332b88 	.word	0x00332b88
  341118:	00000878 	.word	0x00000878
  34111c:	0000041c 	.word	0x0000041c
  341120:	00000424 	.word	0x00000424
  341124:	0000042c 	.word	0x0000042c
  341128:	00000434 	.word	0x00000434
  34112c:	0000043c 	.word	0x0000043c
  341130:	00000444 	.word	0x00000444
  341134:	0000044c 	.word	0x0000044c
  341138:	3cf5c28f 	.word	0x3cf5c28f
  34113c:	00000454 	.word	0x00000454
  341140:	fff4e684 	.word	0xfff4e684
