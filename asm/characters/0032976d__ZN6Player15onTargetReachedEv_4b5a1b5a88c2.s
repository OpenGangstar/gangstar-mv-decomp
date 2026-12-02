/* _ZN6Player15onTargetReachedEv
 * Player::onTargetReached()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67688
 * Address: 0x0032976d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67688
 * Status: analysis listing
 */

0032976c <_ZN6Player15onTargetReachedEv>:
  32976c:	b570      	push	{r4, r5, r6, lr}
  32976e:	6803      	ldr	r3, [r0, #0]
  329770:	25e2      	movs	r5, #226
  329772:	1c04      	adds	r4, r0, #0
  329774:	6c9b      	ldr	r3, [r3, #72]
  329776:	4798      	blx	r3
  329778:	00ed      	lsls	r5, r5, #3
  32977a:	f79b ff6f 	bl	2c565c <_ZN6Weapon4hideEv>
  32977e:	5961      	ldr	r1, [r4, r5]
  329780:	1c20      	adds	r0, r4, #0
  329782:	f7fe fc99 	bl	3280b8 <_ZN6Player12justStoleCarEP7Vehicle>
  329786:	2300      	movs	r3, #0
  329788:	5163      	str	r3, [r4, r5]
  32978a:	bd70      	pop	{r4, r5, r6, pc}
