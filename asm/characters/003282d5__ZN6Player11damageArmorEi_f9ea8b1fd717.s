/* _ZN6Player11damageArmorEi
 * Player::damageArmor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57224
 * Address: 0x003282d5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57224
 * Status: analysis listing
 */

003282d4 <_ZN6Player11damageArmorEi>:
  3282d4:	b570      	push	{r4, r5, r6, lr}
  3282d6:	4b07      	ldr	r3, [pc, #28]	(3282f4 <_ZN6Player11damageArmorEi+0x20>)
  3282d8:	4a07      	ldr	r2, [pc, #28]	(3282f8 <_ZN6Player11damageArmorEi+0x24>)
  3282da:	1c05      	adds	r5, r0, #0
  3282dc:	447b      	add	r3, pc
  3282de:	589b      	ldr	r3, [r3, r2]
  3282e0:	1c0c      	adds	r4, r1, #0
  3282e2:	2100      	movs	r1, #0
  3282e4:	6818      	ldr	r0, [r3, #0]
  3282e6:	f78d fc53 	bl	2b5b90 <_ZN11CHudManager12pokeArmorBarEb>
  3282ea:	1d28      	adds	r0, r5, #4
  3282ec:	1c21      	adds	r1, r4, #0
  3282ee:	f7e4 fbe5 	bl	30cabc <_ZN9Character11damageArmorEi>
  3282f2:	bd70      	pop	{r4, r5, r6, pc}
  3282f4:	0034b8a8 	.word	0x0034b8a8
  3282f8:	000034a4 	.word	0x000034a4
