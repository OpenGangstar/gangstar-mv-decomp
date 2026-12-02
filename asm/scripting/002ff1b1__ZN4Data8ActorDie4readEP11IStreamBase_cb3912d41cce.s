/* _ZN4Data8ActorDie4readEP11IStreamBase
 * Data::ActorDie::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60692
 * Address: 0x002ff1b1  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDie
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60692
 * Status: analysis listing
 */

002ff1b0 <_ZN4Data8ActorDie4readEP11IStreamBase>:
  2ff1b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ff1b2:	4647      	mov	r7, r8
  2ff1b4:	b480      	push	{r7}
  2ff1b6:	1d03      	adds	r3, r0, #4
  2ff1b8:	b082      	sub	sp, #8
  2ff1ba:	1c04      	adds	r4, r0, #0
  2ff1bc:	1c0d      	adds	r5, r1, #0
  2ff1be:	1c08      	adds	r0, r1, #0
  2ff1c0:	1c19      	adds	r1, r3, #0
  2ff1c2:	4698      	mov	r8, r3
  2ff1c4:	f7c9 ff4c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ff1c8:	2301      	movs	r3, #1
  2ff1ca:	9301      	str	r3, [sp, #4]
  2ff1cc:	af01      	add	r7, sp, #4
  2ff1ce:	4e2c      	ldr	r6, [pc, #176]	(2ff280 <_ZN4Data8ActorDie4readEP11IStreamBase+0xd0>)
  2ff1d0:	783b      	ldrb	r3, [r7, #0]
  2ff1d2:	447e      	add	r6, pc
  2ff1d4:	2b00      	cmp	r3, #0
  2ff1d6:	d10f      	bne.n	2ff1f8 <_ZN4Data8ActorDie4readEP11IStreamBase+0x48>
  2ff1d8:	4643      	mov	r3, r8
  2ff1da:	1de2      	adds	r2, r4, #7
  2ff1dc:	7810      	ldrb	r0, [r2, #0]
  2ff1de:	7819      	ldrb	r1, [r3, #0]
  2ff1e0:	4041      	eors	r1, r0
  2ff1e2:	7019      	strb	r1, [r3, #0]
  2ff1e4:	7810      	ldrb	r0, [r2, #0]
  2ff1e6:	4041      	eors	r1, r0
  2ff1e8:	7011      	strb	r1, [r2, #0]
  2ff1ea:	7818      	ldrb	r0, [r3, #0]
  2ff1ec:	3a01      	subs	r2, #1
  2ff1ee:	4041      	eors	r1, r0
  2ff1f0:	7019      	strb	r1, [r3, #0]
  2ff1f2:	3301      	adds	r3, #1
  2ff1f4:	4293      	cmp	r3, r2
  2ff1f6:	d3f1      	bcc.n	2ff1dc <_ZN4Data8ActorDie4readEP11IStreamBase+0x2c>
  2ff1f8:	1c21      	adds	r1, r4, #0
  2ff1fa:	3108      	adds	r1, #8
  2ff1fc:	1c28      	adds	r0, r5, #0
  2ff1fe:	f7ec f83f 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2ff202:	1c21      	adds	r1, r4, #0
  2ff204:	3109      	adds	r1, #9
  2ff206:	1c28      	adds	r0, r5, #0
  2ff208:	f7ec f83a 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2ff20c:	230c      	movs	r3, #12
  2ff20e:	191b      	adds	r3, r3, r4
  2ff210:	1c19      	adds	r1, r3, #0
  2ff212:	1c28      	adds	r0, r5, #0
  2ff214:	4698      	mov	r8, r3
  2ff216:	f7c9 ff2b 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ff21a:	2301      	movs	r3, #1
  2ff21c:	9301      	str	r3, [sp, #4]
  2ff21e:	783b      	ldrb	r3, [r7, #0]
  2ff220:	2b00      	cmp	r3, #0
  2ff222:	d110      	bne.n	2ff246 <_ZN4Data8ActorDie4readEP11IStreamBase+0x96>
  2ff224:	1c22      	adds	r2, r4, #0
  2ff226:	4643      	mov	r3, r8
  2ff228:	320f      	adds	r2, #15
  2ff22a:	7810      	ldrb	r0, [r2, #0]
  2ff22c:	7819      	ldrb	r1, [r3, #0]
  2ff22e:	4041      	eors	r1, r0
  2ff230:	7019      	strb	r1, [r3, #0]
  2ff232:	7810      	ldrb	r0, [r2, #0]
  2ff234:	4041      	eors	r1, r0
  2ff236:	7011      	strb	r1, [r2, #0]
  2ff238:	7818      	ldrb	r0, [r3, #0]
  2ff23a:	3a01      	subs	r2, #1
  2ff23c:	4041      	eors	r1, r0
  2ff23e:	7019      	strb	r1, [r3, #0]
  2ff240:	3301      	adds	r3, #1
  2ff242:	4293      	cmp	r3, r2
  2ff244:	d3f1      	bcc.n	2ff22a <_ZN4Data8ActorDie4readEP11IStreamBase+0x7a>
  2ff246:	6920      	ldr	r0, [r4, #16]
  2ff248:	2800      	cmp	r0, #0
  2ff24a:	d001      	beq.n	2ff250 <_ZN4Data8ActorDie4readEP11IStreamBase+0xa0>
  2ff24c:	f782 f8e4 	bl	281418 <_ZdaPv>
  2ff250:	68e0      	ldr	r0, [r4, #12]
  2ff252:	490c      	ldr	r1, [pc, #48]	(2ff284 <_ZN4Data8ActorDie4readEP11IStreamBase+0xd4>)
  2ff254:	22f5      	movs	r2, #245
  2ff256:	2302      	movs	r3, #2
  2ff258:	1871      	adds	r1, r6, r1
  2ff25a:	3001      	adds	r0, #1
  2ff25c:	f782 f960 	bl	281520 <_Z11CustomAllocjPKcii>
  2ff260:	68e2      	ldr	r2, [r4, #12]
  2ff262:	1c01      	adds	r1, r0, #0
  2ff264:	6120      	str	r0, [r4, #16]
  2ff266:	2300      	movs	r3, #0
  2ff268:	1c28      	adds	r0, r5, #0
  2ff26a:	f782 fb0d 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ff26e:	6922      	ldr	r2, [r4, #16]
  2ff270:	68e3      	ldr	r3, [r4, #12]
  2ff272:	2100      	movs	r1, #0
  2ff274:	b002      	add	sp, #8
  2ff276:	54d1      	strb	r1, [r2, r3]
  2ff278:	bc04      	pop	{r2}
  2ff27a:	4690      	mov	r8, r2
  2ff27c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ff27e:	46c0      	nop			(mov r8, r8)
  2ff280:	003749b2 	.word	0x003749b2
  2ff284:	fff48c6c 	.word	0xfff48c6c
