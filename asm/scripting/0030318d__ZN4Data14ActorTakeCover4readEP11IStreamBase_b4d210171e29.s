/* _ZN4Data14ActorTakeCover4readEP11IStreamBase
 * Data::ActorTakeCover::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56554
 * Address: 0x0030318d  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorTakeCover
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56554
 * Status: analysis listing
 */

0030318c <_ZN4Data14ActorTakeCover4readEP11IStreamBase>:
  30318c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30318e:	4647      	mov	r7, r8
  303190:	b480      	push	{r7}
  303192:	1d03      	adds	r3, r0, #4
  303194:	b082      	sub	sp, #8
  303196:	1c04      	adds	r4, r0, #0
  303198:	1c0e      	adds	r6, r1, #0
  30319a:	1c08      	adds	r0, r1, #0
  30319c:	1c19      	adds	r1, r3, #0
  30319e:	4698      	mov	r8, r3
  3031a0:	f7c5 ff5e 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3031a4:	2301      	movs	r3, #1
  3031a6:	9301      	str	r3, [sp, #4]
  3031a8:	af01      	add	r7, sp, #4
  3031aa:	4d27      	ldr	r5, [pc, #156]	(303248 <_ZN4Data14ActorTakeCover4readEP11IStreamBase+0xbc>)
  3031ac:	783b      	ldrb	r3, [r7, #0]
  3031ae:	447d      	add	r5, pc
  3031b0:	2b00      	cmp	r3, #0
  3031b2:	d10f      	bne.n	3031d4 <_ZN4Data14ActorTakeCover4readEP11IStreamBase+0x48>
  3031b4:	4643      	mov	r3, r8
  3031b6:	1de2      	adds	r2, r4, #7
  3031b8:	7810      	ldrb	r0, [r2, #0]
  3031ba:	7819      	ldrb	r1, [r3, #0]
  3031bc:	4041      	eors	r1, r0
  3031be:	7019      	strb	r1, [r3, #0]
  3031c0:	7810      	ldrb	r0, [r2, #0]
  3031c2:	4041      	eors	r1, r0
  3031c4:	7011      	strb	r1, [r2, #0]
  3031c6:	7818      	ldrb	r0, [r3, #0]
  3031c8:	3a01      	subs	r2, #1
  3031ca:	4041      	eors	r1, r0
  3031cc:	7019      	strb	r1, [r3, #0]
  3031ce:	3301      	adds	r3, #1
  3031d0:	4293      	cmp	r3, r2
  3031d2:	d3f1      	bcc.n	3031b8 <_ZN4Data14ActorTakeCover4readEP11IStreamBase+0x2c>
  3031d4:	2308      	movs	r3, #8
  3031d6:	191b      	adds	r3, r3, r4
  3031d8:	1c19      	adds	r1, r3, #0
  3031da:	1c30      	adds	r0, r6, #0
  3031dc:	4698      	mov	r8, r3
  3031de:	f7c5 ff47 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3031e2:	2301      	movs	r3, #1
  3031e4:	9301      	str	r3, [sp, #4]
  3031e6:	783b      	ldrb	r3, [r7, #0]
  3031e8:	2b00      	cmp	r3, #0
  3031ea:	d110      	bne.n	30320e <_ZN4Data14ActorTakeCover4readEP11IStreamBase+0x82>
  3031ec:	1c22      	adds	r2, r4, #0
  3031ee:	4643      	mov	r3, r8
  3031f0:	320b      	adds	r2, #11
  3031f2:	7810      	ldrb	r0, [r2, #0]
  3031f4:	7819      	ldrb	r1, [r3, #0]
  3031f6:	4041      	eors	r1, r0
  3031f8:	7019      	strb	r1, [r3, #0]
  3031fa:	7810      	ldrb	r0, [r2, #0]
  3031fc:	4041      	eors	r1, r0
  3031fe:	7011      	strb	r1, [r2, #0]
  303200:	7818      	ldrb	r0, [r3, #0]
  303202:	3a01      	subs	r2, #1
  303204:	4041      	eors	r1, r0
  303206:	7019      	strb	r1, [r3, #0]
  303208:	3301      	adds	r3, #1
  30320a:	4293      	cmp	r3, r2
  30320c:	d3f1      	bcc.n	3031f2 <_ZN4Data14ActorTakeCover4readEP11IStreamBase+0x66>
  30320e:	68e0      	ldr	r0, [r4, #12]
  303210:	2800      	cmp	r0, #0
  303212:	d001      	beq.n	303218 <_ZN4Data14ActorTakeCover4readEP11IStreamBase+0x8c>
  303214:	f77e f900 	bl	281418 <_ZdaPv>
  303218:	68a0      	ldr	r0, [r4, #8]
  30321a:	490c      	ldr	r1, [pc, #48]	(30324c <_ZN4Data14ActorTakeCover4readEP11IStreamBase+0xc0>)
  30321c:	4a0c      	ldr	r2, [pc, #48]	(303250 <_ZN4Data14ActorTakeCover4readEP11IStreamBase+0xc4>)
  30321e:	2302      	movs	r3, #2
  303220:	1869      	adds	r1, r5, r1
  303222:	3001      	adds	r0, #1
  303224:	f77e f97c 	bl	281520 <_Z11CustomAllocjPKcii>
  303228:	68a2      	ldr	r2, [r4, #8]
  30322a:	1c01      	adds	r1, r0, #0
  30322c:	60e0      	str	r0, [r4, #12]
  30322e:	2300      	movs	r3, #0
  303230:	1c30      	adds	r0, r6, #0
  303232:	f77e fb29 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  303236:	68e2      	ldr	r2, [r4, #12]
  303238:	68a3      	ldr	r3, [r4, #8]
  30323a:	2100      	movs	r1, #0
  30323c:	b002      	add	sp, #8
  30323e:	54d1      	strb	r1, [r2, r3]
  303240:	bc04      	pop	{r2}
  303242:	4690      	mov	r8, r2
  303244:	bdf0      	pop	{r4, r5, r6, r7, pc}
  303246:	46c0      	nop			(mov r8, r8)
  303248:	003709d6 	.word	0x003709d6
  30324c:	fff48c6c 	.word	0xfff48c6c
  303250:	000004e2 	.word	0x000004e2
