/* _ZN7Widgets12Achievements11SetCategoryEi
 * Widgets::Achievements::SetCategory(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46995
 * Address: 0x00360309  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46995
 * Status: analysis listing
 */

00360308 <_ZN7Widgets12Achievements11SetCategoryEi>:
  360308:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36030a:	4657      	mov	r7, sl
  36030c:	4646      	mov	r6, r8
  36030e:	b4c0      	push	{r6, r7}
  360310:	4b1a      	ldr	r3, [pc, #104]	(36037c <_ZN7Widgets12Achievements11SetCategoryEi+0x74>)
  360312:	4a1b      	ldr	r2, [pc, #108]	(360380 <_ZN7Widgets12Achievements11SetCategoryEi+0x78>)
  360314:	1c05      	adds	r5, r0, #0
  360316:	447b      	add	r3, pc
  360318:	589a      	ldr	r2, [r3, r2]
  36031a:	1c0e      	adds	r6, r1, #0
  36031c:	6817      	ldr	r7, [r2, #0]
  36031e:	228c      	movs	r2, #140
  360320:	6269      	str	r1, [r5, #36]
  360322:	2100      	movs	r1, #0
  360324:	5081      	str	r1, [r0, r2]
  360326:	2200      	movs	r2, #0
  360328:	2f00      	cmp	r7, #0
  36032a:	dd21      	ble.n	360370 <_ZN7Widgets12Achievements11SetCategoryEi+0x68>
  36032c:	4a15      	ldr	r2, [pc, #84]	(360384 <_ZN7Widgets12Achievements11SetCategoryEi+0x7c>)
  36032e:	2400      	movs	r4, #0
  360330:	589b      	ldr	r3, [r3, r2]
  360332:	228c      	movs	r2, #140
  360334:	4692      	mov	sl, r2
  360336:	681b      	ldr	r3, [r3, #0]
  360338:	4698      	mov	r8, r3
  36033a:	e003      	b.n	360344 <_ZN7Widgets12Achievements11SetCategoryEi+0x3c>
  36033c:	3401      	adds	r4, #1
  36033e:	42bc      	cmp	r4, r7
  360340:	da14      	bge.n	36036c <_ZN7Widgets12Achievements11SetCategoryEi+0x64>
  360342:	6a6e      	ldr	r6, [r5, #36]
  360344:	4640      	mov	r0, r8
  360346:	1c21      	adds	r1, r4, #0
  360348:	f76c fc58 	bl	2ccbfc <_ZNK18AchievementManager20getAchievementFromIDEi>
  36034c:	6803      	ldr	r3, [r0, #0]
  36034e:	42b3      	cmp	r3, r6
  360350:	d1f4      	bne.n	36033c <_ZN7Widgets12Achievements11SetCategoryEi+0x34>
  360352:	4652      	mov	r2, sl
  360354:	58ab      	ldr	r3, [r5, r2]
  360356:	1c1a      	adds	r2, r3, #0
  360358:	320a      	adds	r2, #10
  36035a:	0092      	lsls	r2, r2, #2
  36035c:	18aa      	adds	r2, r5, r2
  36035e:	6054      	str	r4, [r2, #4]
  360360:	3301      	adds	r3, #1
  360362:	4652      	mov	r2, sl
  360364:	3401      	adds	r4, #1
  360366:	50ab      	str	r3, [r5, r2]
  360368:	42bc      	cmp	r4, r7
  36036a:	dbea      	blt.n	360342 <_ZN7Widgets12Achievements11SetCategoryEi+0x3a>
  36036c:	238c      	movs	r3, #140
  36036e:	58ea      	ldr	r2, [r5, r3]
  360370:	616a      	str	r2, [r5, #20]
  360372:	bc0c      	pop	{r2, r3}
  360374:	4690      	mov	r8, r2
  360376:	469a      	mov	sl, r3
  360378:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36037a:	46c0      	nop			(mov r8, r8)
  36037c:	0031386e 	.word	0x0031386e
  360380:	00001ae4 	.word	0x00001ae4
  360384:	00000950 	.word	0x00000950
