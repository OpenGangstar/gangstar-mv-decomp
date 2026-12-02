/* _ZN6Player20equipBestMeleeWeaponEv
 * Player::equipBestMeleeWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55236
 * Address: 0x003279d9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55236
 * Status: analysis listing
 */

003279d8 <_ZN6Player20equipBestMeleeWeaponEv>:
  3279d8:	b570      	push	{r4, r5, r6, lr}
  3279da:	4b09      	ldr	r3, [pc, #36]	(327a00 <_ZN6Player20equipBestMeleeWeaponEv+0x28>)
  3279dc:	4909      	ldr	r1, [pc, #36]	(327a04 <_ZN6Player20equipBestMeleeWeaponEv+0x2c>)
  3279de:	6802      	ldr	r2, [r0, #0]
  3279e0:	447b      	add	r3, pc
  3279e2:	585b      	ldr	r3, [r3, r1]
  3279e4:	6f55      	ldr	r5, [r2, #116]
  3279e6:	1c04      	adds	r4, r0, #0
  3279e8:	681e      	ldr	r6, [r3, #0]
  3279ea:	2390      	movs	r3, #144
  3279ec:	58d3      	ldr	r3, [r2, r3]
  3279ee:	4798      	blx	r3
  3279f0:	1c01      	adds	r1, r0, #0
  3279f2:	1c30      	adds	r0, r6, #0
  3279f4:	f79f fff0 	bl	2c79d8 <_ZN13WeaponManager26getBestUnlockedMeleeWeaponER11WeaponInfos>
  3279f8:	1c01      	adds	r1, r0, #0
  3279fa:	1c20      	adds	r0, r4, #0
  3279fc:	47a8      	blx	r5
  3279fe:	bd70      	pop	{r4, r5, r6, pc}
  327a00:	0034c1a4 	.word	0x0034c1a4
  327a04:	00001224 	.word	0x00001224
