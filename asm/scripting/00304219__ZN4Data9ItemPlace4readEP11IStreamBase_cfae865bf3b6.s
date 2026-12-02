/* _ZN4Data9ItemPlace4readEP11IStreamBase
 * Data::ItemPlace::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66474
 * Address: 0x00304219  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ItemPlace
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66474
 * Status: analysis listing
 */

00304218 <_ZN4Data9ItemPlace4readEP11IStreamBase>:
  304218:	b5f0      	push	{r4, r5, r6, r7, lr}
  30421a:	4647      	mov	r7, r8
  30421c:	b480      	push	{r7}
  30421e:	1d03      	adds	r3, r0, #4
  304220:	b082      	sub	sp, #8
  304222:	1c04      	adds	r4, r0, #0
  304224:	1c0d      	adds	r5, r1, #0
  304226:	1c08      	adds	r0, r1, #0
  304228:	1c19      	adds	r1, r3, #0
  30422a:	4698      	mov	r8, r3
  30422c:	f7c4 ff18 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304230:	2301      	movs	r3, #1
  304232:	9301      	str	r3, [sp, #4]
  304234:	af01      	add	r7, sp, #4
  304236:	4e35      	ldr	r6, [pc, #212]	(30430c <_ZN4Data9ItemPlace4readEP11IStreamBase+0xf4>)
  304238:	783b      	ldrb	r3, [r7, #0]
  30423a:	447e      	add	r6, pc
  30423c:	2b00      	cmp	r3, #0
  30423e:	d10f      	bne.n	304260 <_ZN4Data9ItemPlace4readEP11IStreamBase+0x48>
  304240:	4643      	mov	r3, r8
  304242:	1de2      	adds	r2, r4, #7
  304244:	7810      	ldrb	r0, [r2, #0]
  304246:	7819      	ldrb	r1, [r3, #0]
  304248:	4041      	eors	r1, r0
  30424a:	7019      	strb	r1, [r3, #0]
  30424c:	7810      	ldrb	r0, [r2, #0]
  30424e:	4041      	eors	r1, r0
  304250:	7011      	strb	r1, [r2, #0]
  304252:	7818      	ldrb	r0, [r3, #0]
  304254:	3a01      	subs	r2, #1
  304256:	4041      	eors	r1, r0
  304258:	7019      	strb	r1, [r3, #0]
  30425a:	3301      	adds	r3, #1
  30425c:	4293      	cmp	r3, r2
  30425e:	d3f1      	bcc.n	304244 <_ZN4Data9ItemPlace4readEP11IStreamBase+0x2c>
  304260:	2308      	movs	r3, #8
  304262:	191b      	adds	r3, r3, r4
  304264:	1c19      	adds	r1, r3, #0
  304266:	1c28      	adds	r0, r5, #0
  304268:	4698      	mov	r8, r3
  30426a:	f7c4 fef9 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30426e:	2301      	movs	r3, #1
  304270:	9301      	str	r3, [sp, #4]
  304272:	783b      	ldrb	r3, [r7, #0]
  304274:	2b00      	cmp	r3, #0
  304276:	d110      	bne.n	30429a <_ZN4Data9ItemPlace4readEP11IStreamBase+0x82>
  304278:	1c22      	adds	r2, r4, #0
  30427a:	4643      	mov	r3, r8
  30427c:	320b      	adds	r2, #11
  30427e:	7810      	ldrb	r0, [r2, #0]
  304280:	7819      	ldrb	r1, [r3, #0]
  304282:	4041      	eors	r1, r0
  304284:	7019      	strb	r1, [r3, #0]
  304286:	7810      	ldrb	r0, [r2, #0]
  304288:	4041      	eors	r1, r0
  30428a:	7011      	strb	r1, [r2, #0]
  30428c:	7818      	ldrb	r0, [r3, #0]
  30428e:	3a01      	subs	r2, #1
  304290:	4041      	eors	r1, r0
  304292:	7019      	strb	r1, [r3, #0]
  304294:	3301      	adds	r3, #1
  304296:	4293      	cmp	r3, r2
  304298:	d3f1      	bcc.n	30427e <_ZN4Data9ItemPlace4readEP11IStreamBase+0x66>
  30429a:	230c      	movs	r3, #12
  30429c:	191b      	adds	r3, r3, r4
  30429e:	1c19      	adds	r1, r3, #0
  3042a0:	1c28      	adds	r0, r5, #0
  3042a2:	4698      	mov	r8, r3
  3042a4:	f7c4 fee4 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3042a8:	2301      	movs	r3, #1
  3042aa:	9301      	str	r3, [sp, #4]
  3042ac:	783b      	ldrb	r3, [r7, #0]
  3042ae:	2b00      	cmp	r3, #0
  3042b0:	d110      	bne.n	3042d4 <_ZN4Data9ItemPlace4readEP11IStreamBase+0xbc>
  3042b2:	1c22      	adds	r2, r4, #0
  3042b4:	4643      	mov	r3, r8
  3042b6:	320f      	adds	r2, #15
  3042b8:	7810      	ldrb	r0, [r2, #0]
  3042ba:	7819      	ldrb	r1, [r3, #0]
  3042bc:	4041      	eors	r1, r0
  3042be:	7019      	strb	r1, [r3, #0]
  3042c0:	7810      	ldrb	r0, [r2, #0]
  3042c2:	4041      	eors	r1, r0
  3042c4:	7011      	strb	r1, [r2, #0]
  3042c6:	7818      	ldrb	r0, [r3, #0]
  3042c8:	3a01      	subs	r2, #1
  3042ca:	4041      	eors	r1, r0
  3042cc:	7019      	strb	r1, [r3, #0]
  3042ce:	3301      	adds	r3, #1
  3042d0:	4293      	cmp	r3, r2
  3042d2:	d3f1      	bcc.n	3042b8 <_ZN4Data9ItemPlace4readEP11IStreamBase+0xa0>
  3042d4:	6920      	ldr	r0, [r4, #16]
  3042d6:	2800      	cmp	r0, #0
  3042d8:	d001      	beq.n	3042de <_ZN4Data9ItemPlace4readEP11IStreamBase+0xc6>
  3042da:	f77d f89d 	bl	281418 <_ZdaPv>
  3042de:	68e0      	ldr	r0, [r4, #12]
  3042e0:	490b      	ldr	r1, [pc, #44]	(304310 <_ZN4Data9ItemPlace4readEP11IStreamBase+0xf8>)
  3042e2:	4a0c      	ldr	r2, [pc, #48]	(304314 <_ZN4Data9ItemPlace4readEP11IStreamBase+0xfc>)
  3042e4:	2302      	movs	r3, #2
  3042e6:	1871      	adds	r1, r6, r1
  3042e8:	3001      	adds	r0, #1
  3042ea:	f77d f919 	bl	281520 <_Z11CustomAllocjPKcii>
  3042ee:	68e2      	ldr	r2, [r4, #12]
  3042f0:	1c01      	adds	r1, r0, #0
  3042f2:	6120      	str	r0, [r4, #16]
  3042f4:	2300      	movs	r3, #0
  3042f6:	1c28      	adds	r0, r5, #0
  3042f8:	f77d fac6 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3042fc:	6922      	ldr	r2, [r4, #16]
  3042fe:	68e3      	ldr	r3, [r4, #12]
  304300:	2100      	movs	r1, #0
  304302:	b002      	add	sp, #8
  304304:	54d1      	strb	r1, [r2, r3]
  304306:	bc04      	pop	{r2}
  304308:	4690      	mov	r8, r2
  30430a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30430c:	0036f94a 	.word	0x0036f94a
  304310:	fff48c6c 	.word	0xfff48c6c
  304314:	000006c1 	.word	0x000006c1
