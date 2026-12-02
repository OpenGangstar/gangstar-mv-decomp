/* _ZN4Data9MetroPath4readEP11IStreamBase
 * Data::MetroPath::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52775
 * Address: 0x00324149  Size: 0x1b8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:MetroPath:Data::MetroPath
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52775
 * Status: analysis listing
 */

00324148 <_ZN4Data9MetroPath4readEP11IStreamBase>:
  324148:	b5f0      	push	{r4, r5, r6, r7, lr}
  32414a:	4657      	mov	r7, sl
  32414c:	464e      	mov	r6, r9
  32414e:	4645      	mov	r5, r8
  324150:	b4e0      	push	{r5, r6, r7}
  324152:	680b      	ldr	r3, [r1, #0]
  324154:	4a68      	ldr	r2, [pc, #416]	(3242f8 <_ZN4Data9MetroPath4readEP11IStreamBase+0x1b0>)
  324156:	1d05      	adds	r5, r0, #4
  324158:	b082      	sub	sp, #8
  32415a:	4692      	mov	sl, r2
  32415c:	695f      	ldr	r7, [r3, #20]
  32415e:	1c04      	adds	r4, r0, #0
  324160:	2204      	movs	r2, #4
  324162:	2300      	movs	r3, #0
  324164:	1c08      	adds	r0, r1, #0
  324166:	1c0e      	adds	r6, r1, #0
  324168:	1c29      	adds	r1, r5, #0
  32416a:	47b8      	blx	r7
  32416c:	2301      	movs	r3, #1
  32416e:	9301      	str	r3, [sp, #4]
  324170:	ab01      	add	r3, sp, #4
  324172:	4698      	mov	r8, r3
  324174:	781b      	ldrb	r3, [r3, #0]
  324176:	44fa      	add	sl, pc
  324178:	2b00      	cmp	r3, #0
  32417a:	d10e      	bne.n	32419a <_ZN4Data9MetroPath4readEP11IStreamBase+0x52>
  32417c:	1de3      	adds	r3, r4, #7
  32417e:	7819      	ldrb	r1, [r3, #0]
  324180:	782a      	ldrb	r2, [r5, #0]
  324182:	404a      	eors	r2, r1
  324184:	702a      	strb	r2, [r5, #0]
  324186:	7819      	ldrb	r1, [r3, #0]
  324188:	404a      	eors	r2, r1
  32418a:	701a      	strb	r2, [r3, #0]
  32418c:	7829      	ldrb	r1, [r5, #0]
  32418e:	3b01      	subs	r3, #1
  324190:	404a      	eors	r2, r1
  324192:	702a      	strb	r2, [r5, #0]
  324194:	3501      	adds	r5, #1
  324196:	429d      	cmp	r5, r3
  324198:	d3f1      	bcc.n	32417e <_ZN4Data9MetroPath4readEP11IStreamBase+0x36>
  32419a:	68a0      	ldr	r0, [r4, #8]
  32419c:	2800      	cmp	r0, #0
  32419e:	d001      	beq.n	3241a4 <_ZN4Data9MetroPath4readEP11IStreamBase+0x5c>
  3241a0:	f75d f93a 	bl	281418 <_ZdaPv>
  3241a4:	4955      	ldr	r1, [pc, #340]	(3242fc <_ZN4Data9MetroPath4readEP11IStreamBase+0x1b4>)
  3241a6:	6860      	ldr	r0, [r4, #4]
  3241a8:	2211      	movs	r2, #17
  3241aa:	4689      	mov	r9, r1
  3241ac:	4651      	mov	r1, sl
  3241ae:	4449      	add	r1, r9
  3241b0:	2302      	movs	r3, #2
  3241b2:	3001      	adds	r0, #1
  3241b4:	f75d f9b4 	bl	281520 <_Z11CustomAllocjPKcii>
  3241b8:	6862      	ldr	r2, [r4, #4]
  3241ba:	1c01      	adds	r1, r0, #0
  3241bc:	60a0      	str	r0, [r4, #8]
  3241be:	2300      	movs	r3, #0
  3241c0:	1c30      	adds	r0, r6, #0
  3241c2:	f75d fb61 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3241c6:	6863      	ldr	r3, [r4, #4]
  3241c8:	68a2      	ldr	r2, [r4, #8]
  3241ca:	1c25      	adds	r5, r4, #0
  3241cc:	2100      	movs	r1, #0
  3241ce:	350c      	adds	r5, #12
  3241d0:	54d1      	strb	r1, [r2, r3]
  3241d2:	1c30      	adds	r0, r6, #0
  3241d4:	1c29      	adds	r1, r5, #0
  3241d6:	f7a4 ff43 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3241da:	2301      	movs	r3, #1
  3241dc:	9301      	str	r3, [sp, #4]
  3241de:	4641      	mov	r1, r8
  3241e0:	780b      	ldrb	r3, [r1, #0]
  3241e2:	2b00      	cmp	r3, #0
  3241e4:	d10f      	bne.n	324206 <_ZN4Data9MetroPath4readEP11IStreamBase+0xbe>
  3241e6:	1c23      	adds	r3, r4, #0
  3241e8:	330f      	adds	r3, #15
  3241ea:	7819      	ldrb	r1, [r3, #0]
  3241ec:	782a      	ldrb	r2, [r5, #0]
  3241ee:	404a      	eors	r2, r1
  3241f0:	702a      	strb	r2, [r5, #0]
  3241f2:	7819      	ldrb	r1, [r3, #0]
  3241f4:	404a      	eors	r2, r1
  3241f6:	701a      	strb	r2, [r3, #0]
  3241f8:	7829      	ldrb	r1, [r5, #0]
  3241fa:	3b01      	subs	r3, #1
  3241fc:	404a      	eors	r2, r1
  3241fe:	702a      	strb	r2, [r5, #0]
  324200:	3501      	adds	r5, #1
  324202:	429d      	cmp	r5, r3
  324204:	d3f1      	bcc.n	3241ea <_ZN4Data9MetroPath4readEP11IStreamBase+0xa2>
  324206:	6833      	ldr	r3, [r6, #0]
  324208:	1c25      	adds	r5, r4, #0
  32420a:	3510      	adds	r5, #16
  32420c:	695f      	ldr	r7, [r3, #20]
  32420e:	1c30      	adds	r0, r6, #0
  324210:	2204      	movs	r2, #4
  324212:	2300      	movs	r3, #0
  324214:	1c29      	adds	r1, r5, #0
  324216:	47b8      	blx	r7
  324218:	2301      	movs	r3, #1
  32421a:	9301      	str	r3, [sp, #4]
  32421c:	4642      	mov	r2, r8
  32421e:	7813      	ldrb	r3, [r2, #0]
  324220:	2b00      	cmp	r3, #0
  324222:	d10f      	bne.n	324244 <_ZN4Data9MetroPath4readEP11IStreamBase+0xfc>
  324224:	1c23      	adds	r3, r4, #0
  324226:	3313      	adds	r3, #19
  324228:	7819      	ldrb	r1, [r3, #0]
  32422a:	782a      	ldrb	r2, [r5, #0]
  32422c:	404a      	eors	r2, r1
  32422e:	702a      	strb	r2, [r5, #0]
  324230:	7819      	ldrb	r1, [r3, #0]
  324232:	404a      	eors	r2, r1
  324234:	701a      	strb	r2, [r3, #0]
  324236:	7829      	ldrb	r1, [r5, #0]
  324238:	3b01      	subs	r3, #1
  32423a:	404a      	eors	r2, r1
  32423c:	702a      	strb	r2, [r5, #0]
  32423e:	3501      	adds	r5, #1
  324240:	429d      	cmp	r5, r3
  324242:	d3f1      	bcc.n	324228 <_ZN4Data9MetroPath4readEP11IStreamBase+0xe0>
  324244:	6960      	ldr	r0, [r4, #20]
  324246:	2800      	cmp	r0, #0
  324248:	d001      	beq.n	32424e <_ZN4Data9MetroPath4readEP11IStreamBase+0x106>
  32424a:	f75d f8e5 	bl	281418 <_ZdaPv>
  32424e:	6920      	ldr	r0, [r4, #16]
  324250:	1e43      	subs	r3, r0, #1
  324252:	3303      	adds	r3, #3
  324254:	d920      	bls.n	324298 <_ZN4Data9MetroPath4readEP11IStreamBase+0x150>
  324256:	1c25      	adds	r5, r4, #0
  324258:	3518      	adds	r5, #24
  32425a:	1c30      	adds	r0, r6, #0
  32425c:	1c29      	adds	r1, r5, #0
  32425e:	f7a4 feff 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  324262:	2301      	movs	r3, #1
  324264:	9301      	str	r3, [sp, #4]
  324266:	4642      	mov	r2, r8
  324268:	7813      	ldrb	r3, [r2, #0]
  32426a:	2b00      	cmp	r3, #0
  32426c:	d10e      	bne.n	32428c <_ZN4Data9MetroPath4readEP11IStreamBase+0x144>
  32426e:	341b      	adds	r4, #27
  324270:	7822      	ldrb	r2, [r4, #0]
  324272:	782b      	ldrb	r3, [r5, #0]
  324274:	4053      	eors	r3, r2
  324276:	702b      	strb	r3, [r5, #0]
  324278:	7822      	ldrb	r2, [r4, #0]
  32427a:	4053      	eors	r3, r2
  32427c:	7023      	strb	r3, [r4, #0]
  32427e:	782a      	ldrb	r2, [r5, #0]
  324280:	3c01      	subs	r4, #1
  324282:	4053      	eors	r3, r2
  324284:	702b      	strb	r3, [r5, #0]
  324286:	3501      	adds	r5, #1
  324288:	42a5      	cmp	r5, r4
  32428a:	d3f1      	bcc.n	324270 <_ZN4Data9MetroPath4readEP11IStreamBase+0x128>
  32428c:	b002      	add	sp, #8
  32428e:	bc1c      	pop	{r2, r3, r4}
  324290:	4690      	mov	r8, r2
  324292:	4699      	mov	r9, r3
  324294:	46a2      	mov	sl, r4
  324296:	bdf0      	pop	{r4, r5, r6, r7, pc}
  324298:	4651      	mov	r1, sl
  32429a:	2302      	movs	r3, #2
  32429c:	0080      	lsls	r0, r0, #2
  32429e:	4449      	add	r1, r9
  3242a0:	2221      	movs	r2, #33
  3242a2:	f75d f93d 	bl	281520 <_Z11CustomAllocjPKcii>
  3242a6:	6923      	ldr	r3, [r4, #16]
  3242a8:	6160      	str	r0, [r4, #20]
  3242aa:	2b00      	cmp	r3, #0
  3242ac:	d0d3      	beq.n	324256 <_ZN4Data9MetroPath4readEP11IStreamBase+0x10e>
  3242ae:	2101      	movs	r1, #1
  3242b0:	2500      	movs	r5, #0
  3242b2:	468a      	mov	sl, r1
  3242b4:	00af      	lsls	r7, r5, #2
  3242b6:	19c1      	adds	r1, r0, r7
  3242b8:	1c30      	adds	r0, r6, #0
  3242ba:	f7a4 fed1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3242be:	4653      	mov	r3, sl
  3242c0:	6962      	ldr	r2, [r4, #20]
  3242c2:	4641      	mov	r1, r8
  3242c4:	9301      	str	r3, [sp, #4]
  3242c6:	780b      	ldrb	r3, [r1, #0]
  3242c8:	2b00      	cmp	r3, #0
  3242ca:	d10f      	bne.n	3242ec <_ZN4Data9MetroPath4readEP11IStreamBase+0x1a4>
  3242cc:	19d7      	adds	r7, r2, r7
  3242ce:	1cfb      	adds	r3, r7, #3
  3242d0:	7819      	ldrb	r1, [r3, #0]
  3242d2:	783a      	ldrb	r2, [r7, #0]
  3242d4:	404a      	eors	r2, r1
  3242d6:	703a      	strb	r2, [r7, #0]
  3242d8:	7819      	ldrb	r1, [r3, #0]
  3242da:	404a      	eors	r2, r1
  3242dc:	701a      	strb	r2, [r3, #0]
  3242de:	7839      	ldrb	r1, [r7, #0]
  3242e0:	3b01      	subs	r3, #1
  3242e2:	404a      	eors	r2, r1
  3242e4:	703a      	strb	r2, [r7, #0]
  3242e6:	3701      	adds	r7, #1
  3242e8:	429f      	cmp	r7, r3
  3242ea:	d3f1      	bcc.n	3242d0 <_ZN4Data9MetroPath4readEP11IStreamBase+0x188>
  3242ec:	6923      	ldr	r3, [r4, #16]
  3242ee:	3501      	adds	r5, #1
  3242f0:	42ab      	cmp	r3, r5
  3242f2:	d9b0      	bls.n	324256 <_ZN4Data9MetroPath4readEP11IStreamBase+0x10e>
  3242f4:	6960      	ldr	r0, [r4, #20]
  3242f6:	e7dd      	b.n	3242b4 <_ZN4Data9MetroPath4readEP11IStreamBase+0x16c>
  3242f8:	0034fa0e 	.word	0x0034fa0e
  3242fc:	fff4a12c 	.word	0xfff4a12c
