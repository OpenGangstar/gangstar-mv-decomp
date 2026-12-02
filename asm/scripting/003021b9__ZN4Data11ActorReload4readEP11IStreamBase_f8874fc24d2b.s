/* _ZN4Data11ActorReload4readEP11IStreamBase
 * Data::ActorReload::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71940
 * Address: 0x003021b9  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorReload
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71940
 * Status: analysis listing
 */

003021b8 <_ZN4Data11ActorReload4readEP11IStreamBase>:
  3021b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3021ba:	4647      	mov	r7, r8
  3021bc:	b480      	push	{r7}
  3021be:	1d03      	adds	r3, r0, #4
  3021c0:	b082      	sub	sp, #8
  3021c2:	1c04      	adds	r4, r0, #0
  3021c4:	1c0e      	adds	r6, r1, #0
  3021c6:	1c08      	adds	r0, r1, #0
  3021c8:	1c19      	adds	r1, r3, #0
  3021ca:	4698      	mov	r8, r3
  3021cc:	f7c6 ff48 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3021d0:	2301      	movs	r3, #1
  3021d2:	9301      	str	r3, [sp, #4]
  3021d4:	af01      	add	r7, sp, #4
  3021d6:	4d27      	ldr	r5, [pc, #156]	(302274 <_ZN4Data11ActorReload4readEP11IStreamBase+0xbc>)
  3021d8:	783b      	ldrb	r3, [r7, #0]
  3021da:	447d      	add	r5, pc
  3021dc:	2b00      	cmp	r3, #0
  3021de:	d10f      	bne.n	302200 <_ZN4Data11ActorReload4readEP11IStreamBase+0x48>
  3021e0:	4643      	mov	r3, r8
  3021e2:	1de2      	adds	r2, r4, #7
  3021e4:	7810      	ldrb	r0, [r2, #0]
  3021e6:	7819      	ldrb	r1, [r3, #0]
  3021e8:	4041      	eors	r1, r0
  3021ea:	7019      	strb	r1, [r3, #0]
  3021ec:	7810      	ldrb	r0, [r2, #0]
  3021ee:	4041      	eors	r1, r0
  3021f0:	7011      	strb	r1, [r2, #0]
  3021f2:	7818      	ldrb	r0, [r3, #0]
  3021f4:	3a01      	subs	r2, #1
  3021f6:	4041      	eors	r1, r0
  3021f8:	7019      	strb	r1, [r3, #0]
  3021fa:	3301      	adds	r3, #1
  3021fc:	4293      	cmp	r3, r2
  3021fe:	d3f1      	bcc.n	3021e4 <_ZN4Data11ActorReload4readEP11IStreamBase+0x2c>
  302200:	2308      	movs	r3, #8
  302202:	191b      	adds	r3, r3, r4
  302204:	1c19      	adds	r1, r3, #0
  302206:	1c30      	adds	r0, r6, #0
  302208:	4698      	mov	r8, r3
  30220a:	f7c6 ff31 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30220e:	2301      	movs	r3, #1
  302210:	9301      	str	r3, [sp, #4]
  302212:	783b      	ldrb	r3, [r7, #0]
  302214:	2b00      	cmp	r3, #0
  302216:	d110      	bne.n	30223a <_ZN4Data11ActorReload4readEP11IStreamBase+0x82>
  302218:	1c22      	adds	r2, r4, #0
  30221a:	4643      	mov	r3, r8
  30221c:	320b      	adds	r2, #11
  30221e:	7810      	ldrb	r0, [r2, #0]
  302220:	7819      	ldrb	r1, [r3, #0]
  302222:	4041      	eors	r1, r0
  302224:	7019      	strb	r1, [r3, #0]
  302226:	7810      	ldrb	r0, [r2, #0]
  302228:	4041      	eors	r1, r0
  30222a:	7011      	strb	r1, [r2, #0]
  30222c:	7818      	ldrb	r0, [r3, #0]
  30222e:	3a01      	subs	r2, #1
  302230:	4041      	eors	r1, r0
  302232:	7019      	strb	r1, [r3, #0]
  302234:	3301      	adds	r3, #1
  302236:	4293      	cmp	r3, r2
  302238:	d3f1      	bcc.n	30221e <_ZN4Data11ActorReload4readEP11IStreamBase+0x66>
  30223a:	68e0      	ldr	r0, [r4, #12]
  30223c:	2800      	cmp	r0, #0
  30223e:	d001      	beq.n	302244 <_ZN4Data11ActorReload4readEP11IStreamBase+0x8c>
  302240:	f77f f8ea 	bl	281418 <_ZdaPv>
  302244:	68a0      	ldr	r0, [r4, #8]
  302246:	490c      	ldr	r1, [pc, #48]	(302278 <_ZN4Data11ActorReload4readEP11IStreamBase+0xc0>)
  302248:	4a0c      	ldr	r2, [pc, #48]	(30227c <_ZN4Data11ActorReload4readEP11IStreamBase+0xc4>)
  30224a:	2302      	movs	r3, #2
  30224c:	1869      	adds	r1, r5, r1
  30224e:	3001      	adds	r0, #1
  302250:	f77f f966 	bl	281520 <_Z11CustomAllocjPKcii>
  302254:	68a2      	ldr	r2, [r4, #8]
  302256:	1c01      	adds	r1, r0, #0
  302258:	60e0      	str	r0, [r4, #12]
  30225a:	2300      	movs	r3, #0
  30225c:	1c30      	adds	r0, r6, #0
  30225e:	f77f fb13 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  302262:	68e2      	ldr	r2, [r4, #12]
  302264:	68a3      	ldr	r3, [r4, #8]
  302266:	2100      	movs	r1, #0
  302268:	b002      	add	sp, #8
  30226a:	54d1      	strb	r1, [r2, r3]
  30226c:	bc04      	pop	{r2}
  30226e:	4690      	mov	r8, r2
  302270:	bdf0      	pop	{r4, r5, r6, r7, pc}
  302272:	46c0      	nop			(mov r8, r8)
  302274:	003719aa 	.word	0x003719aa
  302278:	fff48c6c 	.word	0xfff48c6c
  30227c:	000002f7 	.word	0x000002f7
