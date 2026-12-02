/* _ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE
 * TouchScreenBase::getTouchIDInRegion(glitch::core::rect<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48017
 * Address: 0x003675d5  Size: 0x96
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48017
 * Status: analysis listing
 */

003675d4 <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE>:
  3675d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3675d6:	4657      	mov	r7, sl
  3675d8:	464e      	mov	r6, r9
  3675da:	4645      	mov	r5, r8
  3675dc:	b4e0      	push	{r5, r6, r7}
  3675de:	23ea      	movs	r3, #234
  3675e0:	005b      	lsls	r3, r3, #1
  3675e2:	58c3      	ldr	r3, [r0, r3]
  3675e4:	4688      	mov	r8, r1
  3675e6:	4699      	mov	r9, r3
  3675e8:	2b00      	cmp	r3, #0
  3675ea:	dd3b      	ble.n	367664 <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x90>
  3675ec:	680b      	ldr	r3, [r1, #0]
  3675ee:	1c04      	adds	r4, r0, #0
  3675f0:	2500      	movs	r5, #0
  3675f2:	469a      	mov	sl, r3
  3675f4:	2314      	movs	r3, #20
  3675f6:	5ee0      	ldrsh	r0, [r4, r3]
  3675f8:	f717 ebca 	blx	27ed90 <_stack+0x1fed90>
  3675fc:	4651      	mov	r1, sl
  3675fe:	1c06      	adds	r6, r0, #0
  367600:	8ae7      	ldrh	r7, [r4, #22]
  367602:	f717 e9bc 	blx	27e97c <_stack+0x1fe97c>
  367606:	2800      	cmp	r0, #0
  367608:	d028      	beq.n	36765c <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x88>
  36760a:	043f      	lsls	r7, r7, #16
  36760c:	1438      	asrs	r0, r7, #16
  36760e:	f717 ebc0 	blx	27ed90 <_stack+0x1fed90>
  367612:	4643      	mov	r3, r8
  367614:	6859      	ldr	r1, [r3, #4]
  367616:	1c07      	adds	r7, r0, #0
  367618:	f717 e9b0 	blx	27e97c <_stack+0x1fe97c>
  36761c:	2800      	cmp	r0, #0
  36761e:	d01d      	beq.n	36765c <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x88>
  367620:	4643      	mov	r3, r8
  367622:	1c30      	adds	r0, r6, #0
  367624:	6899      	ldr	r1, [r3, #8]
  367626:	f717 ebd2 	blx	27edcc <_stack+0x1fedcc>
  36762a:	2800      	cmp	r0, #0
  36762c:	d016      	beq.n	36765c <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x88>
  36762e:	4643      	mov	r3, r8
  367630:	1c38      	adds	r0, r7, #0
  367632:	68d9      	ldr	r1, [r3, #12]
  367634:	f717 ebca 	blx	27edcc <_stack+0x1fedcc>
  367638:	2800      	cmp	r0, #0
  36763a:	d00f      	beq.n	36765c <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x88>
  36763c:	1c23      	adds	r3, r4, #0
  36763e:	3328      	adds	r3, #40
  367640:	781b      	ldrb	r3, [r3, #0]
  367642:	2b00      	cmp	r3, #0
  367644:	d00a      	beq.n	36765c <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x88>
  367646:	1c23      	adds	r3, r4, #0
  367648:	3334      	adds	r3, #52
  36764a:	781b      	ldrb	r3, [r3, #0]
  36764c:	2b00      	cmp	r3, #0
  36764e:	d005      	beq.n	36765c <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x88>
  367650:	1c28      	adds	r0, r5, #0
  367652:	bc1c      	pop	{r2, r3, r4}
  367654:	4690      	mov	r8, r2
  367656:	4699      	mov	r9, r3
  367658:	46a2      	mov	sl, r4
  36765a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36765c:	3501      	adds	r5, #1
  36765e:	3438      	adds	r4, #56
  367660:	454d      	cmp	r5, r9
  367662:	dbc7      	blt.n	3675f4 <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x20>
  367664:	2501      	movs	r5, #1
  367666:	426d      	negs	r5, r5
  367668:	e7f2      	b.n	367650 <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x7c>
