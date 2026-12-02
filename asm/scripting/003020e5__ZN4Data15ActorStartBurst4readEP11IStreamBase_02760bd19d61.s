/* _ZN4Data15ActorStartBurst4readEP11IStreamBase
 * Data::ActorStartBurst::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68896
 * Address: 0x003020e5  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStartBurst
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68896
 * Status: analysis listing
 */

003020e4 <_ZN4Data15ActorStartBurst4readEP11IStreamBase>:
  3020e4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3020e6:	4647      	mov	r7, r8
  3020e8:	b480      	push	{r7}
  3020ea:	1d03      	adds	r3, r0, #4
  3020ec:	b082      	sub	sp, #8
  3020ee:	1c04      	adds	r4, r0, #0
  3020f0:	1c0e      	adds	r6, r1, #0
  3020f2:	1c08      	adds	r0, r1, #0
  3020f4:	1c19      	adds	r1, r3, #0
  3020f6:	4698      	mov	r8, r3
  3020f8:	f7c6 ffb2 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3020fc:	2301      	movs	r3, #1
  3020fe:	9301      	str	r3, [sp, #4]
  302100:	af01      	add	r7, sp, #4
  302102:	4d27      	ldr	r5, [pc, #156]	(3021a0 <_ZN4Data15ActorStartBurst4readEP11IStreamBase+0xbc>)
  302104:	783b      	ldrb	r3, [r7, #0]
  302106:	447d      	add	r5, pc
  302108:	2b00      	cmp	r3, #0
  30210a:	d10f      	bne.n	30212c <_ZN4Data15ActorStartBurst4readEP11IStreamBase+0x48>
  30210c:	4643      	mov	r3, r8
  30210e:	1de2      	adds	r2, r4, #7
  302110:	7810      	ldrb	r0, [r2, #0]
  302112:	7819      	ldrb	r1, [r3, #0]
  302114:	4041      	eors	r1, r0
  302116:	7019      	strb	r1, [r3, #0]
  302118:	7810      	ldrb	r0, [r2, #0]
  30211a:	4041      	eors	r1, r0
  30211c:	7011      	strb	r1, [r2, #0]
  30211e:	7818      	ldrb	r0, [r3, #0]
  302120:	3a01      	subs	r2, #1
  302122:	4041      	eors	r1, r0
  302124:	7019      	strb	r1, [r3, #0]
  302126:	3301      	adds	r3, #1
  302128:	4293      	cmp	r3, r2
  30212a:	d3f1      	bcc.n	302110 <_ZN4Data15ActorStartBurst4readEP11IStreamBase+0x2c>
  30212c:	2308      	movs	r3, #8
  30212e:	191b      	adds	r3, r3, r4
  302130:	1c19      	adds	r1, r3, #0
  302132:	1c30      	adds	r0, r6, #0
  302134:	4698      	mov	r8, r3
  302136:	f7c6 ff9b 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30213a:	2301      	movs	r3, #1
  30213c:	9301      	str	r3, [sp, #4]
  30213e:	783b      	ldrb	r3, [r7, #0]
  302140:	2b00      	cmp	r3, #0
  302142:	d110      	bne.n	302166 <_ZN4Data15ActorStartBurst4readEP11IStreamBase+0x82>
  302144:	1c22      	adds	r2, r4, #0
  302146:	4643      	mov	r3, r8
  302148:	320b      	adds	r2, #11
  30214a:	7810      	ldrb	r0, [r2, #0]
  30214c:	7819      	ldrb	r1, [r3, #0]
  30214e:	4041      	eors	r1, r0
  302150:	7019      	strb	r1, [r3, #0]
  302152:	7810      	ldrb	r0, [r2, #0]
  302154:	4041      	eors	r1, r0
  302156:	7011      	strb	r1, [r2, #0]
  302158:	7818      	ldrb	r0, [r3, #0]
  30215a:	3a01      	subs	r2, #1
  30215c:	4041      	eors	r1, r0
  30215e:	7019      	strb	r1, [r3, #0]
  302160:	3301      	adds	r3, #1
  302162:	4293      	cmp	r3, r2
  302164:	d3f1      	bcc.n	30214a <_ZN4Data15ActorStartBurst4readEP11IStreamBase+0x66>
  302166:	68e0      	ldr	r0, [r4, #12]
  302168:	2800      	cmp	r0, #0
  30216a:	d001      	beq.n	302170 <_ZN4Data15ActorStartBurst4readEP11IStreamBase+0x8c>
  30216c:	f77f f954 	bl	281418 <_ZdaPv>
  302170:	68a0      	ldr	r0, [r4, #8]
  302172:	490c      	ldr	r1, [pc, #48]	(3021a4 <_ZN4Data15ActorStartBurst4readEP11IStreamBase+0xc0>)
  302174:	4a0c      	ldr	r2, [pc, #48]	(3021a8 <_ZN4Data15ActorStartBurst4readEP11IStreamBase+0xc4>)
  302176:	2302      	movs	r3, #2
  302178:	1869      	adds	r1, r5, r1
  30217a:	3001      	adds	r0, #1
  30217c:	f77f f9d0 	bl	281520 <_Z11CustomAllocjPKcii>
  302180:	68a2      	ldr	r2, [r4, #8]
  302182:	1c01      	adds	r1, r0, #0
  302184:	60e0      	str	r0, [r4, #12]
  302186:	2300      	movs	r3, #0
  302188:	1c30      	adds	r0, r6, #0
  30218a:	f77f fb7d 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30218e:	68e2      	ldr	r2, [r4, #12]
  302190:	68a3      	ldr	r3, [r4, #8]
  302192:	2100      	movs	r1, #0
  302194:	b002      	add	sp, #8
  302196:	54d1      	strb	r1, [r2, r3]
  302198:	bc04      	pop	{r2}
  30219a:	4690      	mov	r8, r2
  30219c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30219e:	46c0      	nop			(mov r8, r8)
  3021a0:	00371a7e 	.word	0x00371a7e
  3021a4:	fff48c6c 	.word	0xfff48c6c
  3021a8:	00000441 	.word	0x00000441
