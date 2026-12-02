/* _ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE
 * TouchScreenBase::getTouchIDInitiatedInRegion(glitch::core::rect<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72013
 * Address: 0x0036753d  Size: 0x96
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72013
 * Status: analysis listing
 */

0036753c <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE>:
  36753c:	b5f0      	push	{r4, r5, r6, r7, lr}
  36753e:	4657      	mov	r7, sl
  367540:	464e      	mov	r6, r9
  367542:	4645      	mov	r5, r8
  367544:	b4e0      	push	{r5, r6, r7}
  367546:	23ea      	movs	r3, #234
  367548:	005b      	lsls	r3, r3, #1
  36754a:	58c3      	ldr	r3, [r0, r3]
  36754c:	4688      	mov	r8, r1
  36754e:	4699      	mov	r9, r3
  367550:	2b00      	cmp	r3, #0
  367552:	dd3b      	ble.n	3675cc <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x90>
  367554:	680b      	ldr	r3, [r1, #0]
  367556:	1c04      	adds	r4, r0, #0
  367558:	2500      	movs	r5, #0
  36755a:	469a      	mov	sl, r3
  36755c:	230c      	movs	r3, #12
  36755e:	5ee0      	ldrsh	r0, [r4, r3]
  367560:	f717 ec16 	blx	27ed90 <_stack+0x1fed90>
  367564:	4651      	mov	r1, sl
  367566:	1c06      	adds	r6, r0, #0
  367568:	89e7      	ldrh	r7, [r4, #14]
  36756a:	f717 ea08 	blx	27e97c <_stack+0x1fe97c>
  36756e:	2800      	cmp	r0, #0
  367570:	d028      	beq.n	3675c4 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x88>
  367572:	043f      	lsls	r7, r7, #16
  367574:	1438      	asrs	r0, r7, #16
  367576:	f717 ec0c 	blx	27ed90 <_stack+0x1fed90>
  36757a:	4643      	mov	r3, r8
  36757c:	6859      	ldr	r1, [r3, #4]
  36757e:	1c07      	adds	r7, r0, #0
  367580:	f717 e9fc 	blx	27e97c <_stack+0x1fe97c>
  367584:	2800      	cmp	r0, #0
  367586:	d01d      	beq.n	3675c4 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x88>
  367588:	4643      	mov	r3, r8
  36758a:	1c30      	adds	r0, r6, #0
  36758c:	6899      	ldr	r1, [r3, #8]
  36758e:	f717 ec1e 	blx	27edcc <_stack+0x1fedcc>
  367592:	2800      	cmp	r0, #0
  367594:	d016      	beq.n	3675c4 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x88>
  367596:	4643      	mov	r3, r8
  367598:	1c38      	adds	r0, r7, #0
  36759a:	68d9      	ldr	r1, [r3, #12]
  36759c:	f717 ec16 	blx	27edcc <_stack+0x1fedcc>
  3675a0:	2800      	cmp	r0, #0
  3675a2:	d00f      	beq.n	3675c4 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x88>
  3675a4:	1c23      	adds	r3, r4, #0
  3675a6:	3328      	adds	r3, #40
  3675a8:	781b      	ldrb	r3, [r3, #0]
  3675aa:	2b00      	cmp	r3, #0
  3675ac:	d00a      	beq.n	3675c4 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x88>
  3675ae:	1c23      	adds	r3, r4, #0
  3675b0:	3334      	adds	r3, #52
  3675b2:	781b      	ldrb	r3, [r3, #0]
  3675b4:	2b00      	cmp	r3, #0
  3675b6:	d005      	beq.n	3675c4 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x88>
  3675b8:	1c28      	adds	r0, r5, #0
  3675ba:	bc1c      	pop	{r2, r3, r4}
  3675bc:	4690      	mov	r8, r2
  3675be:	4699      	mov	r9, r3
  3675c0:	46a2      	mov	sl, r4
  3675c2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3675c4:	3501      	adds	r5, #1
  3675c6:	3438      	adds	r4, #56
  3675c8:	454d      	cmp	r5, r9
  3675ca:	dbc7      	blt.n	36755c <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x20>
  3675cc:	2501      	movs	r5, #1
  3675ce:	426d      	negs	r5, r5
  3675d0:	e7f2      	b.n	3675b8 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x7c>
