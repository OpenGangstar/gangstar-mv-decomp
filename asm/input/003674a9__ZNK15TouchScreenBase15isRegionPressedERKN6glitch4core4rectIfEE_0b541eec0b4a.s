/* _ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE
 * TouchScreenBase::isRegionPressed(glitch::core::rect<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48993
 * Address: 0x003674a9  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48993
 * Status: analysis listing
 */

003674a8 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE>:
  3674a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3674aa:	4657      	mov	r7, sl
  3674ac:	464e      	mov	r6, r9
  3674ae:	4645      	mov	r5, r8
  3674b0:	b4e0      	push	{r5, r6, r7}
  3674b2:	23ea      	movs	r3, #234
  3674b4:	005b      	lsls	r3, r3, #1
  3674b6:	58c3      	ldr	r3, [r0, r3]
  3674b8:	4688      	mov	r8, r1
  3674ba:	4699      	mov	r9, r3
  3674bc:	2b00      	cmp	r3, #0
  3674be:	dd3b      	ble.n	367538 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x90>
  3674c0:	680b      	ldr	r3, [r1, #0]
  3674c2:	1c04      	adds	r4, r0, #0
  3674c4:	2500      	movs	r5, #0
  3674c6:	469a      	mov	sl, r3
  3674c8:	2314      	movs	r3, #20
  3674ca:	5ee0      	ldrsh	r0, [r4, r3]
  3674cc:	f717 ec60 	blx	27ed90 <_stack+0x1fed90>
  3674d0:	4651      	mov	r1, sl
  3674d2:	1c06      	adds	r6, r0, #0
  3674d4:	8ae7      	ldrh	r7, [r4, #22]
  3674d6:	f717 ea52 	blx	27e97c <_stack+0x1fe97c>
  3674da:	2800      	cmp	r0, #0
  3674dc:	d028      	beq.n	367530 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x88>
  3674de:	043f      	lsls	r7, r7, #16
  3674e0:	1438      	asrs	r0, r7, #16
  3674e2:	f717 ec56 	blx	27ed90 <_stack+0x1fed90>
  3674e6:	4643      	mov	r3, r8
  3674e8:	6859      	ldr	r1, [r3, #4]
  3674ea:	1c07      	adds	r7, r0, #0
  3674ec:	f717 ea46 	blx	27e97c <_stack+0x1fe97c>
  3674f0:	2800      	cmp	r0, #0
  3674f2:	d01d      	beq.n	367530 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x88>
  3674f4:	4643      	mov	r3, r8
  3674f6:	1c30      	adds	r0, r6, #0
  3674f8:	6899      	ldr	r1, [r3, #8]
  3674fa:	f717 ec68 	blx	27edcc <_stack+0x1fedcc>
  3674fe:	2800      	cmp	r0, #0
  367500:	d016      	beq.n	367530 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x88>
  367502:	4643      	mov	r3, r8
  367504:	1c38      	adds	r0, r7, #0
  367506:	68d9      	ldr	r1, [r3, #12]
  367508:	f717 ec60 	blx	27edcc <_stack+0x1fedcc>
  36750c:	2800      	cmp	r0, #0
  36750e:	d00f      	beq.n	367530 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x88>
  367510:	1c23      	adds	r3, r4, #0
  367512:	3328      	adds	r3, #40
  367514:	781b      	ldrb	r3, [r3, #0]
  367516:	2b00      	cmp	r3, #0
  367518:	d00a      	beq.n	367530 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x88>
  36751a:	1c23      	adds	r3, r4, #0
  36751c:	3334      	adds	r3, #52
  36751e:	781b      	ldrb	r3, [r3, #0]
  367520:	2b00      	cmp	r3, #0
  367522:	d005      	beq.n	367530 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x88>
  367524:	2001      	movs	r0, #1
  367526:	bc1c      	pop	{r2, r3, r4}
  367528:	4690      	mov	r8, r2
  36752a:	4699      	mov	r9, r3
  36752c:	46a2      	mov	sl, r4
  36752e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  367530:	3501      	adds	r5, #1
  367532:	3438      	adds	r4, #56
  367534:	454d      	cmp	r5, r9
  367536:	dbc7      	blt.n	3674c8 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x20>
  367538:	2000      	movs	r0, #0
  36753a:	e7f4      	b.n	367526 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x7e>
