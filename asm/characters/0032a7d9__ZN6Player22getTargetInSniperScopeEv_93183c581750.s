/* _ZN6Player22getTargetInSniperScopeEv
 * Player::getTargetInSniperScope()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67913
 * Address: 0x0032a7d9  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67913
 * Status: analysis listing
 */

0032a7d8 <_ZN6Player22getTargetInSniperScopeEv>:
  32a7d8:	b510      	push	{r4, lr}
  32a7da:	6803      	ldr	r3, [r0, #0]
  32a7dc:	1c04      	adds	r4, r0, #0
  32a7de:	695b      	ldr	r3, [r3, #20]
  32a7e0:	4798      	blx	r3
  32a7e2:	2800      	cmp	r0, #0
  32a7e4:	d101      	bne.n	32a7ea <_ZN6Player22getTargetInSniperScopeEv+0x12>
  32a7e6:	2000      	movs	r0, #0
  32a7e8:	bd10      	pop	{r4, pc}
  32a7ea:	6823      	ldr	r3, [r4, #0]
  32a7ec:	1c20      	adds	r0, r4, #0
  32a7ee:	6c9b      	ldr	r3, [r3, #72]
  32a7f0:	4798      	blx	r3
  32a7f2:	f79a fe97 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  32a7f6:	280e      	cmp	r0, #14
  32a7f8:	d1f5      	bne.n	32a7e6 <_ZN6Player22getTargetInSniperScopeEv+0xe>
  32a7fa:	6823      	ldr	r3, [r4, #0]
  32a7fc:	1c20      	adds	r0, r4, #0
  32a7fe:	6c9b      	ldr	r3, [r3, #72]
  32a800:	4798      	blx	r3
  32a802:	1d21      	adds	r1, r4, #4
  32a804:	f79b f9a2 	bl	2c5b4c <_ZN6Weapon24getTargetPointedByWeaponEP9Character>
  32a808:	e7ee      	b.n	32a7e8 <_ZN6Player22getTargetInSniperScopeEv+0x10>
