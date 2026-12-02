/* _ZN4Data4Prop4readEP11IStreamBase
 * Data::Prop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46547
 * Address: 0x003080f9  Size: 0x174
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:Prop:Data::Prop
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46547
 * Status: analysis listing
 */

003080f8 <_ZN4Data4Prop4readEP11IStreamBase>:
  3080f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3080fa:	4657      	mov	r7, sl
  3080fc:	4646      	mov	r6, r8
  3080fe:	b4c0      	push	{r6, r7}
  308100:	680b      	ldr	r3, [r1, #0]
  308102:	1d04      	adds	r4, r0, #4
  308104:	b083      	sub	sp, #12
  308106:	695b      	ldr	r3, [r3, #20]
  308108:	1c05      	adds	r5, r0, #0
  30810a:	1c0e      	adds	r6, r1, #0
  30810c:	469c      	mov	ip, r3
  30810e:	1c08      	adds	r0, r1, #0
  308110:	2204      	movs	r2, #4
  308112:	2300      	movs	r3, #0
  308114:	1c21      	adds	r1, r4, #0
  308116:	47e0      	blx	ip
  308118:	2301      	movs	r3, #1
  30811a:	aa01      	add	r2, sp, #4
  30811c:	9301      	str	r3, [sp, #4]
  30811e:	4f51      	ldr	r7, [pc, #324]	(308264 <_ZN4Data4Prop4readEP11IStreamBase+0x16c>)
  308120:	7813      	ldrb	r3, [r2, #0]
  308122:	4692      	mov	sl, r2
  308124:	447f      	add	r7, pc
  308126:	2b00      	cmp	r3, #0
  308128:	d10e      	bne.n	308148 <_ZN4Data4Prop4readEP11IStreamBase+0x50>
  30812a:	1deb      	adds	r3, r5, #7
  30812c:	7819      	ldrb	r1, [r3, #0]
  30812e:	7822      	ldrb	r2, [r4, #0]
  308130:	404a      	eors	r2, r1
  308132:	7022      	strb	r2, [r4, #0]
  308134:	7819      	ldrb	r1, [r3, #0]
  308136:	404a      	eors	r2, r1
  308138:	701a      	strb	r2, [r3, #0]
  30813a:	7821      	ldrb	r1, [r4, #0]
  30813c:	3b01      	subs	r3, #1
  30813e:	404a      	eors	r2, r1
  308140:	7022      	strb	r2, [r4, #0]
  308142:	3401      	adds	r4, #1
  308144:	429c      	cmp	r4, r3
  308146:	d3f1      	bcc.n	30812c <_ZN4Data4Prop4readEP11IStreamBase+0x34>
  308148:	68a8      	ldr	r0, [r5, #8]
  30814a:	2800      	cmp	r0, #0
  30814c:	d001      	beq.n	308152 <_ZN4Data4Prop4readEP11IStreamBase+0x5a>
  30814e:	f779 f963 	bl	281418 <_ZdaPv>
  308152:	4b45      	ldr	r3, [pc, #276]	(308268 <_ZN4Data4Prop4readEP11IStreamBase+0x170>)
  308154:	6868      	ldr	r0, [r5, #4]
  308156:	2211      	movs	r2, #17
  308158:	18f9      	adds	r1, r7, r3
  30815a:	3001      	adds	r0, #1
  30815c:	4698      	mov	r8, r3
  30815e:	2302      	movs	r3, #2
  308160:	f779 f9de 	bl	281520 <_Z11CustomAllocjPKcii>
  308164:	686a      	ldr	r2, [r5, #4]
  308166:	1c01      	adds	r1, r0, #0
  308168:	60a8      	str	r0, [r5, #8]
  30816a:	2300      	movs	r3, #0
  30816c:	1c30      	adds	r0, r6, #0
  30816e:	f779 fb8b 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  308172:	68aa      	ldr	r2, [r5, #8]
  308174:	686b      	ldr	r3, [r5, #4]
  308176:	2100      	movs	r1, #0
  308178:	1c2c      	adds	r4, r5, #0
  30817a:	54d1      	strb	r1, [r2, r3]
  30817c:	6833      	ldr	r3, [r6, #0]
  30817e:	340c      	adds	r4, #12
  308180:	1c30      	adds	r0, r6, #0
  308182:	695b      	ldr	r3, [r3, #20]
  308184:	1c21      	adds	r1, r4, #0
  308186:	469c      	mov	ip, r3
  308188:	2204      	movs	r2, #4
  30818a:	2300      	movs	r3, #0
  30818c:	47e0      	blx	ip
  30818e:	2301      	movs	r3, #1
  308190:	9301      	str	r3, [sp, #4]
  308192:	4652      	mov	r2, sl
  308194:	7813      	ldrb	r3, [r2, #0]
  308196:	2b00      	cmp	r3, #0
  308198:	d10f      	bne.n	3081ba <_ZN4Data4Prop4readEP11IStreamBase+0xc2>
  30819a:	1c2b      	adds	r3, r5, #0
  30819c:	330f      	adds	r3, #15
  30819e:	7819      	ldrb	r1, [r3, #0]
  3081a0:	7822      	ldrb	r2, [r4, #0]
  3081a2:	404a      	eors	r2, r1
  3081a4:	7022      	strb	r2, [r4, #0]
  3081a6:	7819      	ldrb	r1, [r3, #0]
  3081a8:	404a      	eors	r2, r1
  3081aa:	701a      	strb	r2, [r3, #0]
  3081ac:	7821      	ldrb	r1, [r4, #0]
  3081ae:	3b01      	subs	r3, #1
  3081b0:	404a      	eors	r2, r1
  3081b2:	7022      	strb	r2, [r4, #0]
  3081b4:	3401      	adds	r4, #1
  3081b6:	429c      	cmp	r4, r3
  3081b8:	d3f1      	bcc.n	30819e <_ZN4Data4Prop4readEP11IStreamBase+0xa6>
  3081ba:	6928      	ldr	r0, [r5, #16]
  3081bc:	2800      	cmp	r0, #0
  3081be:	d001      	beq.n	3081c4 <_ZN4Data4Prop4readEP11IStreamBase+0xcc>
  3081c0:	f779 f92a 	bl	281418 <_ZdaPv>
  3081c4:	68e8      	ldr	r0, [r5, #12]
  3081c6:	4643      	mov	r3, r8
  3081c8:	18f9      	adds	r1, r7, r3
  3081ca:	221b      	movs	r2, #27
  3081cc:	2302      	movs	r3, #2
  3081ce:	3001      	adds	r0, #1
  3081d0:	f779 f9a6 	bl	281520 <_Z11CustomAllocjPKcii>
  3081d4:	68ea      	ldr	r2, [r5, #12]
  3081d6:	1c01      	adds	r1, r0, #0
  3081d8:	6128      	str	r0, [r5, #16]
  3081da:	2300      	movs	r3, #0
  3081dc:	1c30      	adds	r0, r6, #0
  3081de:	f779 fb53 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3081e2:	692a      	ldr	r2, [r5, #16]
  3081e4:	68eb      	ldr	r3, [r5, #12]
  3081e6:	2100      	movs	r1, #0
  3081e8:	1c2c      	adds	r4, r5, #0
  3081ea:	54d1      	strb	r1, [r2, r3]
  3081ec:	6833      	ldr	r3, [r6, #0]
  3081ee:	3414      	adds	r4, #20
  3081f0:	1c30      	adds	r0, r6, #0
  3081f2:	695b      	ldr	r3, [r3, #20]
  3081f4:	1c21      	adds	r1, r4, #0
  3081f6:	469c      	mov	ip, r3
  3081f8:	2204      	movs	r2, #4
  3081fa:	2300      	movs	r3, #0
  3081fc:	47e0      	blx	ip
  3081fe:	2301      	movs	r3, #1
  308200:	9301      	str	r3, [sp, #4]
  308202:	4652      	mov	r2, sl
  308204:	7813      	ldrb	r3, [r2, #0]
  308206:	2b00      	cmp	r3, #0
  308208:	d10f      	bne.n	30822a <_ZN4Data4Prop4readEP11IStreamBase+0x132>
  30820a:	1c2b      	adds	r3, r5, #0
  30820c:	3317      	adds	r3, #23
  30820e:	7819      	ldrb	r1, [r3, #0]
  308210:	7822      	ldrb	r2, [r4, #0]
  308212:	404a      	eors	r2, r1
  308214:	7022      	strb	r2, [r4, #0]
  308216:	7819      	ldrb	r1, [r3, #0]
  308218:	404a      	eors	r2, r1
  30821a:	701a      	strb	r2, [r3, #0]
  30821c:	7821      	ldrb	r1, [r4, #0]
  30821e:	3b01      	subs	r3, #1
  308220:	404a      	eors	r2, r1
  308222:	7022      	strb	r2, [r4, #0]
  308224:	3401      	adds	r4, #1
  308226:	429c      	cmp	r4, r3
  308228:	d3f1      	bcc.n	30820e <_ZN4Data4Prop4readEP11IStreamBase+0x116>
  30822a:	69a8      	ldr	r0, [r5, #24]
  30822c:	2800      	cmp	r0, #0
  30822e:	d001      	beq.n	308234 <_ZN4Data4Prop4readEP11IStreamBase+0x13c>
  308230:	f779 f8f2 	bl	281418 <_ZdaPv>
  308234:	6968      	ldr	r0, [r5, #20]
  308236:	4643      	mov	r3, r8
  308238:	18f9      	adds	r1, r7, r3
  30823a:	2225      	movs	r2, #37
  30823c:	2302      	movs	r3, #2
  30823e:	3001      	adds	r0, #1
  308240:	f779 f96e 	bl	281520 <_Z11CustomAllocjPKcii>
  308244:	696a      	ldr	r2, [r5, #20]
  308246:	61a8      	str	r0, [r5, #24]
  308248:	1c01      	adds	r1, r0, #0
  30824a:	2300      	movs	r3, #0
  30824c:	1c30      	adds	r0, r6, #0
  30824e:	f779 fb1b 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  308252:	69aa      	ldr	r2, [r5, #24]
  308254:	696b      	ldr	r3, [r5, #20]
  308256:	2100      	movs	r1, #0
  308258:	b003      	add	sp, #12
  30825a:	54d1      	strb	r1, [r2, r3]
  30825c:	bc0c      	pop	{r2, r3}
  30825e:	4690      	mov	r8, r2
  308260:	469a      	mov	sl, r3
  308262:	bdf0      	pop	{r4, r5, r6, r7, pc}
  308264:	0036ba60 	.word	0x0036ba60
  308268:	fff48e50 	.word	0xfff48e50
