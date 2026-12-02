/* _ZN6Player7addCashEii
 * Player::addCash(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58693
 * Address: 0x00328389  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58693
 * Status: analysis listing
 */

00328388 <_ZN6Player7addCashEii>:
  328388:	b510      	push	{r4, lr}
  32838a:	22e9      	movs	r2, #233
  32838c:	00d2      	lsls	r2, r2, #3
  32838e:	4b08      	ldr	r3, [pc, #32]	(3283b0 <_ZN6Player7addCashEii+0x28>)
  328390:	5c82      	ldrb	r2, [r0, r2]
  328392:	447b      	add	r3, pc
  328394:	2a00      	cmp	r2, #0
  328396:	d001      	beq.n	32839c <_ZN6Player7addCashEii+0x14>
  328398:	2900      	cmp	r1, #0
  32839a:	dd08      	ble.n	3283ae <_ZN6Player7addCashEii+0x26>
  32839c:	4a05      	ldr	r2, [pc, #20]	(3283b4 <_ZN6Player7addCashEii+0x2c>)
  32839e:	5884      	ldr	r4, [r0, r2]
  3283a0:	190c      	adds	r4, r1, r4
  3283a2:	5084      	str	r4, [r0, r2]
  3283a4:	4a04      	ldr	r2, [pc, #16]	(3283b8 <_ZN6Player7addCashEii+0x30>)
  3283a6:	589b      	ldr	r3, [r3, r2]
  3283a8:	6818      	ldr	r0, [r3, #0]
  3283aa:	f78d fbad 	bl	2b5b08 <_ZN11CHudManager7addCashEi>
  3283ae:	bd10      	pop	{r4, pc}
  3283b0:	0034b7f2 	.word	0x0034b7f2
  3283b4:	0000074c 	.word	0x0000074c
  3283b8:	000034a4 	.word	0x000034a4
