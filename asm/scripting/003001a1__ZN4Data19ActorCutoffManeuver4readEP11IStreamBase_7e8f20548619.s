/* _ZN4Data19ActorCutoffManeuver4readEP11IStreamBase
 * Data::ActorCutoffManeuver::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67146
 * Address: 0x003001a1  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCutoffManeuver
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67146
 * Status: analysis listing
 */

003001a0 <_ZN4Data19ActorCutoffManeuver4readEP11IStreamBase>:
  3001a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3001a2:	4647      	mov	r7, r8
  3001a4:	b480      	push	{r7}
  3001a6:	1d03      	adds	r3, r0, #4
  3001a8:	b082      	sub	sp, #8
  3001aa:	1c04      	adds	r4, r0, #0
  3001ac:	1c0e      	adds	r6, r1, #0
  3001ae:	1c08      	adds	r0, r1, #0
  3001b0:	1c19      	adds	r1, r3, #0
  3001b2:	4698      	mov	r8, r3
  3001b4:	f7c8 ff54 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3001b8:	2301      	movs	r3, #1
  3001ba:	9301      	str	r3, [sp, #4]
  3001bc:	af01      	add	r7, sp, #4
  3001be:	4d27      	ldr	r5, [pc, #156]	(30025c <_ZN4Data19ActorCutoffManeuver4readEP11IStreamBase+0xbc>)
  3001c0:	783b      	ldrb	r3, [r7, #0]
  3001c2:	447d      	add	r5, pc
  3001c4:	2b00      	cmp	r3, #0
  3001c6:	d10f      	bne.n	3001e8 <_ZN4Data19ActorCutoffManeuver4readEP11IStreamBase+0x48>
  3001c8:	4643      	mov	r3, r8
  3001ca:	1de2      	adds	r2, r4, #7
  3001cc:	7810      	ldrb	r0, [r2, #0]
  3001ce:	7819      	ldrb	r1, [r3, #0]
  3001d0:	4041      	eors	r1, r0
  3001d2:	7019      	strb	r1, [r3, #0]
  3001d4:	7810      	ldrb	r0, [r2, #0]
  3001d6:	4041      	eors	r1, r0
  3001d8:	7011      	strb	r1, [r2, #0]
  3001da:	7818      	ldrb	r0, [r3, #0]
  3001dc:	3a01      	subs	r2, #1
  3001de:	4041      	eors	r1, r0
  3001e0:	7019      	strb	r1, [r3, #0]
  3001e2:	3301      	adds	r3, #1
  3001e4:	4293      	cmp	r3, r2
  3001e6:	d3f1      	bcc.n	3001cc <_ZN4Data19ActorCutoffManeuver4readEP11IStreamBase+0x2c>
  3001e8:	2308      	movs	r3, #8
  3001ea:	191b      	adds	r3, r3, r4
  3001ec:	1c19      	adds	r1, r3, #0
  3001ee:	1c30      	adds	r0, r6, #0
  3001f0:	4698      	mov	r8, r3
  3001f2:	f7c8 ff3d 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3001f6:	2301      	movs	r3, #1
  3001f8:	9301      	str	r3, [sp, #4]
  3001fa:	783b      	ldrb	r3, [r7, #0]
  3001fc:	2b00      	cmp	r3, #0
  3001fe:	d110      	bne.n	300222 <_ZN4Data19ActorCutoffManeuver4readEP11IStreamBase+0x82>
  300200:	1c22      	adds	r2, r4, #0
  300202:	4643      	mov	r3, r8
  300204:	320b      	adds	r2, #11
  300206:	7810      	ldrb	r0, [r2, #0]
  300208:	7819      	ldrb	r1, [r3, #0]
  30020a:	4041      	eors	r1, r0
  30020c:	7019      	strb	r1, [r3, #0]
  30020e:	7810      	ldrb	r0, [r2, #0]
  300210:	4041      	eors	r1, r0
  300212:	7011      	strb	r1, [r2, #0]
  300214:	7818      	ldrb	r0, [r3, #0]
  300216:	3a01      	subs	r2, #1
  300218:	4041      	eors	r1, r0
  30021a:	7019      	strb	r1, [r3, #0]
  30021c:	3301      	adds	r3, #1
  30021e:	4293      	cmp	r3, r2
  300220:	d3f1      	bcc.n	300206 <_ZN4Data19ActorCutoffManeuver4readEP11IStreamBase+0x66>
  300222:	68e0      	ldr	r0, [r4, #12]
  300224:	2800      	cmp	r0, #0
  300226:	d001      	beq.n	30022c <_ZN4Data19ActorCutoffManeuver4readEP11IStreamBase+0x8c>
  300228:	f781 f8f6 	bl	281418 <_ZdaPv>
  30022c:	68a0      	ldr	r0, [r4, #8]
  30022e:	490c      	ldr	r1, [pc, #48]	(300260 <_ZN4Data19ActorCutoffManeuver4readEP11IStreamBase+0xc0>)
  300230:	22dc      	movs	r2, #220
  300232:	2302      	movs	r3, #2
  300234:	1869      	adds	r1, r5, r1
  300236:	3001      	adds	r0, #1
  300238:	f781 f972 	bl	281520 <_Z11CustomAllocjPKcii>
  30023c:	68a2      	ldr	r2, [r4, #8]
  30023e:	1c01      	adds	r1, r0, #0
  300240:	60e0      	str	r0, [r4, #12]
  300242:	2300      	movs	r3, #0
  300244:	1c30      	adds	r0, r6, #0
  300246:	f781 fb1f 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30024a:	68e2      	ldr	r2, [r4, #12]
  30024c:	68a3      	ldr	r3, [r4, #8]
  30024e:	2100      	movs	r1, #0
  300250:	b002      	add	sp, #8
  300252:	54d1      	strb	r1, [r2, r3]
  300254:	bc04      	pop	{r2}
  300256:	4690      	mov	r8, r2
  300258:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30025a:	46c0      	nop			(mov r8, r8)
  30025c:	003739c2 	.word	0x003739c2
  300260:	fff48c6c 	.word	0xfff48c6c
