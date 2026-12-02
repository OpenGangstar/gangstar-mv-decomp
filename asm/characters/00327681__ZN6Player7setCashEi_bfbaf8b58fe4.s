/* _ZN6Player7setCashEi
 * Player::setCash(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72361
 * Address: 0x00327681  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72361
 * Status: analysis listing
 */

00327680 <_ZN6Player7setCashEi>:
  327680:	23e9      	movs	r3, #233
  327682:	00db      	lsls	r3, r3, #3
  327684:	5cc3      	ldrb	r3, [r0, r3]
  327686:	2b00      	cmp	r3, #0
  327688:	d003      	beq.n	327692 <_ZN6Player7setCashEi+0x12>
  32768a:	4b03      	ldr	r3, [pc, #12]	(327698 <_ZN6Player7setCashEi+0x18>)
  32768c:	58c3      	ldr	r3, [r0, r3]
  32768e:	428b      	cmp	r3, r1
  327690:	da01      	bge.n	327696 <_ZN6Player7setCashEi+0x16>
  327692:	4b01      	ldr	r3, [pc, #4]	(327698 <_ZN6Player7setCashEi+0x18>)
  327694:	50c1      	str	r1, [r0, r3]
  327696:	4770      	bx	lr
  327698:	0000074c 	.word	0x0000074c
