/* _ZN10HelicopterC1Ev
 * Helicopter::Helicopter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60826
 * Address: 0x00341145  Size: 0x158
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60826
 * Status: analysis listing
 */

00341144 <_ZN10HelicopterC1Ev>:
  341144:	b5f0      	push	{r4, r5, r6, r7, lr}
  341146:	4647      	mov	r7, r8
  341148:	b480      	push	{r7}
  34114a:	4e48      	ldr	r6, [pc, #288]	(34126c <_ZN10HelicopterC1Ev+0x128>)
  34114c:	1c04      	adds	r4, r0, #0
  34114e:	f007 fe99 	bl	348e84 <_ZN7VehicleC2Ev>
  341152:	4b47      	ldr	r3, [pc, #284]	(341270 <_ZN10HelicopterC1Ev+0x12c>)
  341154:	447e      	add	r6, pc
  341156:	2500      	movs	r5, #0
  341158:	58f3      	ldr	r3, [r6, r3]
  34115a:	2189      	movs	r1, #137
  34115c:	00c9      	lsls	r1, r1, #3
  34115e:	1c1a      	adds	r2, r3, #0
  341160:	33a9      	adds	r3, #169
  341162:	33ff      	adds	r3, #255
  341164:	62e3      	str	r3, [r4, #44]
  341166:	4b43      	ldr	r3, [pc, #268]	(341274 <_ZN10HelicopterC1Ev+0x130>)
  341168:	3208      	adds	r2, #8
  34116a:	6022      	str	r2, [r4, #0]
  34116c:	50e5      	str	r5, [r4, r3]
  34116e:	4a42      	ldr	r2, [pc, #264]	(341278 <_ZN10HelicopterC1Ev+0x134>)
  341170:	2384      	movs	r3, #132
  341172:	00db      	lsls	r3, r3, #3
  341174:	50e5      	str	r5, [r4, r3]
  341176:	2300      	movs	r3, #0
  341178:	50a3      	str	r3, [r4, r2]
  34117a:	2285      	movs	r2, #133
  34117c:	00d2      	lsls	r2, r2, #3
  34117e:	50a3      	str	r3, [r4, r2]
  341180:	4a3e      	ldr	r2, [pc, #248]	(34127c <_ZN10HelicopterC1Ev+0x138>)
  341182:	2090      	movs	r0, #144
  341184:	0040      	lsls	r0, r0, #1
  341186:	50a3      	str	r3, [r4, r2]
  341188:	2286      	movs	r2, #134
  34118a:	00d2      	lsls	r2, r2, #3
  34118c:	50a3      	str	r3, [r4, r2]
  34118e:	4a3c      	ldr	r2, [pc, #240]	(341280 <_ZN10HelicopterC1Ev+0x13c>)
  341190:	50a5      	str	r5, [r4, r2]
  341192:	2287      	movs	r2, #135
  341194:	00d2      	lsls	r2, r2, #3
  341196:	50a5      	str	r5, [r4, r2]
  341198:	4a3a      	ldr	r2, [pc, #232]	(341284 <_ZN10HelicopterC1Ev+0x140>)
  34119a:	50a5      	str	r5, [r4, r2]
  34119c:	2288      	movs	r2, #136
  34119e:	00d2      	lsls	r2, r2, #3
  3411a0:	50a3      	str	r3, [r4, r2]
  3411a2:	4a39      	ldr	r2, [pc, #228]	(341288 <_ZN10HelicopterC1Ev+0x144>)
  3411a4:	50a5      	str	r5, [r4, r2]
  3411a6:	2201      	movs	r2, #1
  3411a8:	4252      	negs	r2, r2
  3411aa:	5062      	str	r2, [r4, r1]
  3411ac:	4937      	ldr	r1, [pc, #220]	(34128c <_ZN10HelicopterC1Ev+0x148>)
  3411ae:	5062      	str	r2, [r4, r1]
  3411b0:	218a      	movs	r1, #138
  3411b2:	00c9      	lsls	r1, r1, #3
  3411b4:	5062      	str	r2, [r4, r1]
  3411b6:	4936      	ldr	r1, [pc, #216]	(341290 <_ZN10HelicopterC1Ev+0x14c>)
  3411b8:	4a36      	ldr	r2, [pc, #216]	(341294 <_ZN10HelicopterC1Ev+0x150>)
  3411ba:	50a1      	str	r1, [r4, r2]
  3411bc:	22bc      	movs	r2, #188
  3411be:	4936      	ldr	r1, [pc, #216]	(341298 <_ZN10HelicopterC1Ev+0x154>)
  3411c0:	54a3      	strb	r3, [r4, r2]
  3411c2:	2201      	movs	r2, #1
  3411c4:	236c      	movs	r3, #108
  3411c6:	54e2      	strb	r2, [r4, r3]
  3411c8:	2204      	movs	r2, #4
  3411ca:	2384      	movs	r3, #132
  3411cc:	50e2      	str	r2, [r4, r3]
  3411ce:	1871      	adds	r1, r6, r1
  3411d0:	2246      	movs	r2, #70
  3411d2:	2302      	movs	r3, #2
  3411d4:	f740 f9a4 	bl	281520 <_Z11CustomAllocjPKcii>
  3411d8:	2290      	movs	r2, #144
  3411da:	0052      	lsls	r2, r2, #1
  3411dc:	1886      	adds	r6, r0, r2
  3411de:	1c03      	adds	r3, r0, #0
  3411e0:	2200      	movs	r2, #0
  3411e2:	1c19      	adds	r1, r3, #0
  3411e4:	601a      	str	r2, [r3, #0]
  3411e6:	605a      	str	r2, [r3, #4]
  3411e8:	721a      	strb	r2, [r3, #8]
  3411ea:	60dd      	str	r5, [r3, #12]
  3411ec:	611d      	str	r5, [r3, #16]
  3411ee:	615d      	str	r5, [r3, #20]
  3411f0:	619d      	str	r5, [r3, #24]
  3411f2:	61dd      	str	r5, [r3, #28]
  3411f4:	621d      	str	r5, [r3, #32]
  3411f6:	625d      	str	r5, [r3, #36]
  3411f8:	629d      	str	r5, [r3, #40]
  3411fa:	62dd      	str	r5, [r3, #44]
  3411fc:	631d      	str	r5, [r3, #48]
  3411fe:	3134      	adds	r1, #52
  341200:	639d      	str	r5, [r3, #56]
  341202:	63dd      	str	r5, [r3, #60]
  341204:	641d      	str	r5, [r3, #64]
  341206:	645a      	str	r2, [r3, #68]
  341208:	3348      	adds	r3, #72
  34120a:	700a      	strb	r2, [r1, #0]
  34120c:	42b3      	cmp	r3, r6
  34120e:	d1e8      	bne.n	3411e2 <_ZN10HelicopterC1Ev+0x9e>
  341210:	2388      	movs	r3, #136
  341212:	50e0      	str	r0, [r4, r3]
  341214:	2384      	movs	r3, #132
  341216:	58e3      	ldr	r3, [r4, r3]
  341218:	2b00      	cmp	r3, #0
  34121a:	dd23      	ble.n	341264 <_ZN10HelicopterC1Ev+0x120>
  34121c:	2634      	movs	r6, #52
  34121e:	2788      	movs	r7, #136
  341220:	46b0      	mov	r8, r6
  341222:	2100      	movs	r1, #0
  341224:	2200      	movs	r2, #0
  341226:	2300      	movs	r3, #0
  341228:	2684      	movs	r6, #132
  34122a:	46bc      	mov	ip, r7
  34122c:	e001      	b.n	341232 <_ZN10HelicopterC1Ev+0xee>
  34122e:	4667      	mov	r7, ip
  341230:	59e0      	ldr	r0, [r4, r7]
  341232:	1840      	adds	r0, r0, r1
  341234:	4647      	mov	r7, r8
  341236:	6003      	str	r3, [r0, #0]
  341238:	6043      	str	r3, [r0, #4]
  34123a:	7203      	strb	r3, [r0, #8]
  34123c:	60c5      	str	r5, [r0, #12]
  34123e:	6105      	str	r5, [r0, #16]
  341240:	6145      	str	r5, [r0, #20]
  341242:	6185      	str	r5, [r0, #24]
  341244:	61c5      	str	r5, [r0, #28]
  341246:	6205      	str	r5, [r0, #32]
  341248:	6245      	str	r5, [r0, #36]
  34124a:	6285      	str	r5, [r0, #40]
  34124c:	62c5      	str	r5, [r0, #44]
  34124e:	6305      	str	r5, [r0, #48]
  341250:	55c3      	strb	r3, [r0, r7]
  341252:	6405      	str	r5, [r0, #64]
  341254:	63c5      	str	r5, [r0, #60]
  341256:	6385      	str	r5, [r0, #56]
  341258:	6443      	str	r3, [r0, #68]
  34125a:	59a0      	ldr	r0, [r4, r6]
  34125c:	3201      	adds	r2, #1
  34125e:	3148      	adds	r1, #72
  341260:	4290      	cmp	r0, r2
  341262:	dce4      	bgt.n	34122e <_ZN10HelicopterC1Ev+0xea>
  341264:	1c20      	adds	r0, r4, #0
  341266:	bc04      	pop	{r2}
  341268:	4690      	mov	r8, r2
  34126a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34126c:	00332a30 	.word	0x00332a30
  341270:	00000878 	.word	0x00000878
  341274:	0000041c 	.word	0x0000041c
  341278:	00000424 	.word	0x00000424
  34127c:	0000042c 	.word	0x0000042c
  341280:	00000434 	.word	0x00000434
  341284:	0000043c 	.word	0x0000043c
  341288:	00000444 	.word	0x00000444
  34128c:	0000044c 	.word	0x0000044c
  341290:	3cf5c28f 	.word	0x3cf5c28f
  341294:	00000454 	.word	0x00000454
  341298:	fff4e684 	.word	0xfff4e684
