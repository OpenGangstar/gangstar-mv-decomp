/* _ZN4Data13ActorWaitStop4readEP11IStreamBase
 * Data::ActorWaitStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67376
 * Address: 0x003030b9  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67376
 * Status: analysis listing
 */

003030b8 <_ZN4Data13ActorWaitStop4readEP11IStreamBase>:
  3030b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3030ba:	4647      	mov	r7, r8
  3030bc:	b480      	push	{r7}
  3030be:	1d03      	adds	r3, r0, #4
  3030c0:	b082      	sub	sp, #8
  3030c2:	1c04      	adds	r4, r0, #0
  3030c4:	1c0e      	adds	r6, r1, #0
  3030c6:	1c08      	adds	r0, r1, #0
  3030c8:	1c19      	adds	r1, r3, #0
  3030ca:	4698      	mov	r8, r3
  3030cc:	f7c5 ffc8 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3030d0:	2301      	movs	r3, #1
  3030d2:	9301      	str	r3, [sp, #4]
  3030d4:	af01      	add	r7, sp, #4
  3030d6:	4d27      	ldr	r5, [pc, #156]	(303174 <_ZN4Data13ActorWaitStop4readEP11IStreamBase+0xbc>)
  3030d8:	783b      	ldrb	r3, [r7, #0]
  3030da:	447d      	add	r5, pc
  3030dc:	2b00      	cmp	r3, #0
  3030de:	d10f      	bne.n	303100 <_ZN4Data13ActorWaitStop4readEP11IStreamBase+0x48>
  3030e0:	4643      	mov	r3, r8
  3030e2:	1de2      	adds	r2, r4, #7
  3030e4:	7810      	ldrb	r0, [r2, #0]
  3030e6:	7819      	ldrb	r1, [r3, #0]
  3030e8:	4041      	eors	r1, r0
  3030ea:	7019      	strb	r1, [r3, #0]
  3030ec:	7810      	ldrb	r0, [r2, #0]
  3030ee:	4041      	eors	r1, r0
  3030f0:	7011      	strb	r1, [r2, #0]
  3030f2:	7818      	ldrb	r0, [r3, #0]
  3030f4:	3a01      	subs	r2, #1
  3030f6:	4041      	eors	r1, r0
  3030f8:	7019      	strb	r1, [r3, #0]
  3030fa:	3301      	adds	r3, #1
  3030fc:	4293      	cmp	r3, r2
  3030fe:	d3f1      	bcc.n	3030e4 <_ZN4Data13ActorWaitStop4readEP11IStreamBase+0x2c>
  303100:	2308      	movs	r3, #8
  303102:	191b      	adds	r3, r3, r4
  303104:	1c19      	adds	r1, r3, #0
  303106:	1c30      	adds	r0, r6, #0
  303108:	4698      	mov	r8, r3
  30310a:	f7c5 ffb1 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30310e:	2301      	movs	r3, #1
  303110:	9301      	str	r3, [sp, #4]
  303112:	783b      	ldrb	r3, [r7, #0]
  303114:	2b00      	cmp	r3, #0
  303116:	d110      	bne.n	30313a <_ZN4Data13ActorWaitStop4readEP11IStreamBase+0x82>
  303118:	1c22      	adds	r2, r4, #0
  30311a:	4643      	mov	r3, r8
  30311c:	320b      	adds	r2, #11
  30311e:	7810      	ldrb	r0, [r2, #0]
  303120:	7819      	ldrb	r1, [r3, #0]
  303122:	4041      	eors	r1, r0
  303124:	7019      	strb	r1, [r3, #0]
  303126:	7810      	ldrb	r0, [r2, #0]
  303128:	4041      	eors	r1, r0
  30312a:	7011      	strb	r1, [r2, #0]
  30312c:	7818      	ldrb	r0, [r3, #0]
  30312e:	3a01      	subs	r2, #1
  303130:	4041      	eors	r1, r0
  303132:	7019      	strb	r1, [r3, #0]
  303134:	3301      	adds	r3, #1
  303136:	4293      	cmp	r3, r2
  303138:	d3f1      	bcc.n	30311e <_ZN4Data13ActorWaitStop4readEP11IStreamBase+0x66>
  30313a:	68e0      	ldr	r0, [r4, #12]
  30313c:	2800      	cmp	r0, #0
  30313e:	d001      	beq.n	303144 <_ZN4Data13ActorWaitStop4readEP11IStreamBase+0x8c>
  303140:	f77e f96a 	bl	281418 <_ZdaPv>
  303144:	68a0      	ldr	r0, [r4, #8]
  303146:	490c      	ldr	r1, [pc, #48]	(303178 <_ZN4Data13ActorWaitStop4readEP11IStreamBase+0xc0>)
  303148:	4a0c      	ldr	r2, [pc, #48]	(30317c <_ZN4Data13ActorWaitStop4readEP11IStreamBase+0xc4>)
  30314a:	2302      	movs	r3, #2
  30314c:	1869      	adds	r1, r5, r1
  30314e:	3001      	adds	r0, #1
  303150:	f77e f9e6 	bl	281520 <_Z11CustomAllocjPKcii>
  303154:	68a2      	ldr	r2, [r4, #8]
  303156:	1c01      	adds	r1, r0, #0
  303158:	60e0      	str	r0, [r4, #12]
  30315a:	2300      	movs	r3, #0
  30315c:	1c30      	adds	r0, r6, #0
  30315e:	f77e fb93 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  303162:	68e2      	ldr	r2, [r4, #12]
  303164:	68a3      	ldr	r3, [r4, #8]
  303166:	2100      	movs	r1, #0
  303168:	b002      	add	sp, #8
  30316a:	54d1      	strb	r1, [r2, r3]
  30316c:	bc04      	pop	{r2}
  30316e:	4690      	mov	r8, r2
  303170:	bdf0      	pop	{r4, r5, r6, r7, pc}
  303172:	46c0      	nop			(mov r8, r8)
  303174:	00370aaa 	.word	0x00370aaa
  303178:	fff48c6c 	.word	0xfff48c6c
  30317c:	000005b9 	.word	0x000005b9
