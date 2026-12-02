/* _ZN6Player14setClosestShopEP4Shop
 * Player::setClosestShop(Shop*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59521
 * Address: 0x003283bd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59521
 * Status: analysis listing
 */

003283bc <_ZN6Player14setClosestShopEP4Shop>:
  3283bc:	b570      	push	{r4, r5, r6, lr}
  3283be:	4b07      	ldr	r3, [pc, #28]	(3283dc <_ZN6Player14setClosestShopEP4Shop+0x20>)
  3283c0:	1c04      	adds	r4, r0, #0
  3283c2:	1c0d      	adds	r5, r1, #0
  3283c4:	58c0      	ldr	r0, [r0, r3]
  3283c6:	2800      	cmp	r0, #0
  3283c8:	d004      	beq.n	3283d4 <_ZN6Player14setClosestShopEP4Shop+0x18>
  3283ca:	42a8      	cmp	r0, r5
  3283cc:	d002      	beq.n	3283d4 <_ZN6Player14setClosestShopEP4Shop+0x18>
  3283ce:	2100      	movs	r1, #0
  3283d0:	f003 fb08 	bl	32b9e4 <_ZN4Shop7triggerEb>
  3283d4:	4b01      	ldr	r3, [pc, #4]	(3283dc <_ZN6Player14setClosestShopEP4Shop+0x20>)
  3283d6:	50e5      	str	r5, [r4, r3]
  3283d8:	bd70      	pop	{r4, r5, r6, pc}
  3283da:	46c0      	nop			(mov r8, r8)
  3283dc:	0000070c 	.word	0x0000070c
