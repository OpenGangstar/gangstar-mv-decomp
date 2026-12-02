/* _ZN12AIControllerD2Ev
 * AIController::~AIController()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54345
 * Address: 0x002c8669  Size: 0x6a
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: AIController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54345
 * Status: analysis listing
 */

002c8668 <_ZN12AIControllerD2Ev>:
  2c8668:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c866a:	4647      	mov	r7, r8
  2c866c:	b480      	push	{r7}
  2c866e:	1c03      	adds	r3, r0, #0
  2c8670:	4680      	mov	r8, r0
  2c8672:	33c4      	adds	r3, #196
  2c8674:	d013      	beq.n	2c869e <_ZN12AIControllerD2Ev+0x36>
  2c8676:	1c06      	adds	r6, r0, #0
  2c8678:	3621      	adds	r6, #33
  2c867a:	1c07      	adds	r7, r0, #0
  2c867c:	36ff      	adds	r6, #255
  2c867e:	3768      	adds	r7, #104
  2c8680:	2e00      	cmp	r6, #0
  2c8682:	d009      	beq.n	2c8698 <_ZN12AIControllerD2Ev+0x30>
  2c8684:	1c34      	adds	r4, r6, #0
  2c8686:	1c35      	adds	r5, r6, #0
  2c8688:	3450      	adds	r4, #80
  2c868a:	3d08      	subs	r5, #8
  2c868c:	1c20      	adds	r0, r4, #0
  2c868e:	3c08      	subs	r4, #8
  2c8690:	f001 fa1c 	bl	2c9acc <_ZN13BehaviorStateD1Ev>
  2c8694:	42ac      	cmp	r4, r5
  2c8696:	d1f9      	bne.n	2c868c <_ZN12AIControllerD2Ev+0x24>
  2c8698:	3e5c      	subs	r6, #92
  2c869a:	42be      	cmp	r6, r7
  2c869c:	d1f0      	bne.n	2c8680 <_ZN12AIControllerD2Ev+0x18>
  2c869e:	4643      	mov	r3, r8
  2c86a0:	3308      	adds	r3, #8
  2c86a2:	d012      	beq.n	2c86ca <_ZN12AIControllerD2Ev+0x62>
  2c86a4:	4646      	mov	r6, r8
  2c86a6:	4647      	mov	r7, r8
  2c86a8:	3664      	adds	r6, #100
  2c86aa:	3f54      	subs	r7, #84
  2c86ac:	2e00      	cmp	r6, #0
  2c86ae:	d009      	beq.n	2c86c4 <_ZN12AIControllerD2Ev+0x5c>
  2c86b0:	1c34      	adds	r4, r6, #0
  2c86b2:	1c35      	adds	r5, r6, #0
  2c86b4:	3450      	adds	r4, #80
  2c86b6:	3d08      	subs	r5, #8
  2c86b8:	1c20      	adds	r0, r4, #0
  2c86ba:	3c08      	subs	r4, #8
  2c86bc:	f001 fa06 	bl	2c9acc <_ZN13BehaviorStateD1Ev>
  2c86c0:	42ac      	cmp	r4, r5
  2c86c2:	d1f9      	bne.n	2c86b8 <_ZN12AIControllerD2Ev+0x50>
  2c86c4:	3e5c      	subs	r6, #92
  2c86c6:	42be      	cmp	r6, r7
  2c86c8:	d1f0      	bne.n	2c86ac <_ZN12AIControllerD2Ev+0x44>
  2c86ca:	4640      	mov	r0, r8
  2c86cc:	bc04      	pop	{r2}
  2c86ce:	4690      	mov	r8, r2
  2c86d0:	bdf0      	pop	{r4, r5, r6, r7, pc}
