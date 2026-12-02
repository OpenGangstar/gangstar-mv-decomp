/* _ZN12AIControllerD1Ev
 * AIController::~AIController()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62396
 * Address: 0x002c86d5  Size: 0x6a
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: AIController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62396
 * Status: analysis listing
 */

002c86d4 <_ZN12AIControllerD1Ev>:
  2c86d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c86d6:	4647      	mov	r7, r8
  2c86d8:	b480      	push	{r7}
  2c86da:	1c03      	adds	r3, r0, #0
  2c86dc:	4680      	mov	r8, r0
  2c86de:	33c4      	adds	r3, #196
  2c86e0:	d013      	beq.n	2c870a <_ZN12AIControllerD1Ev+0x36>
  2c86e2:	1c06      	adds	r6, r0, #0
  2c86e4:	3621      	adds	r6, #33
  2c86e6:	1c07      	adds	r7, r0, #0
  2c86e8:	36ff      	adds	r6, #255
  2c86ea:	3768      	adds	r7, #104
  2c86ec:	2e00      	cmp	r6, #0
  2c86ee:	d009      	beq.n	2c8704 <_ZN12AIControllerD1Ev+0x30>
  2c86f0:	1c34      	adds	r4, r6, #0
  2c86f2:	1c35      	adds	r5, r6, #0
  2c86f4:	3450      	adds	r4, #80
  2c86f6:	3d08      	subs	r5, #8
  2c86f8:	1c20      	adds	r0, r4, #0
  2c86fa:	3c08      	subs	r4, #8
  2c86fc:	f001 f9e6 	bl	2c9acc <_ZN13BehaviorStateD1Ev>
  2c8700:	42ac      	cmp	r4, r5
  2c8702:	d1f9      	bne.n	2c86f8 <_ZN12AIControllerD1Ev+0x24>
  2c8704:	3e5c      	subs	r6, #92
  2c8706:	42be      	cmp	r6, r7
  2c8708:	d1f0      	bne.n	2c86ec <_ZN12AIControllerD1Ev+0x18>
  2c870a:	4643      	mov	r3, r8
  2c870c:	3308      	adds	r3, #8
  2c870e:	d012      	beq.n	2c8736 <_ZN12AIControllerD1Ev+0x62>
  2c8710:	4646      	mov	r6, r8
  2c8712:	4647      	mov	r7, r8
  2c8714:	3664      	adds	r6, #100
  2c8716:	3f54      	subs	r7, #84
  2c8718:	2e00      	cmp	r6, #0
  2c871a:	d009      	beq.n	2c8730 <_ZN12AIControllerD1Ev+0x5c>
  2c871c:	1c34      	adds	r4, r6, #0
  2c871e:	1c35      	adds	r5, r6, #0
  2c8720:	3450      	adds	r4, #80
  2c8722:	3d08      	subs	r5, #8
  2c8724:	1c20      	adds	r0, r4, #0
  2c8726:	3c08      	subs	r4, #8
  2c8728:	f001 f9d0 	bl	2c9acc <_ZN13BehaviorStateD1Ev>
  2c872c:	42ac      	cmp	r4, r5
  2c872e:	d1f9      	bne.n	2c8724 <_ZN12AIControllerD1Ev+0x50>
  2c8730:	3e5c      	subs	r6, #92
  2c8732:	42be      	cmp	r6, r7
  2c8734:	d1f0      	bne.n	2c8718 <_ZN12AIControllerD1Ev+0x44>
  2c8736:	4640      	mov	r0, r8
  2c8738:	bc04      	pop	{r2}
  2c873a:	4690      	mov	r8, r2
  2c873c:	bdf0      	pop	{r4, r5, r6, r7, pc}
