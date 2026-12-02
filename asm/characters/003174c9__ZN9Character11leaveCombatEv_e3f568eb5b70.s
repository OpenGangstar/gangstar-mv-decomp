/* _ZN9Character11leaveCombatEv
 * Character::leaveCombat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60418
 * Address: 0x003174c9  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60418
 * Status: analysis listing
 */

003174c8 <_ZN9Character11leaveCombatEv>:
  3174c8:	b510      	push	{r4, lr}
  3174ca:	2101      	movs	r1, #1
  3174cc:	1c04      	adds	r4, r0, #0
  3174ce:	f7ff ff61 	bl	317394 <_ZN9Character11lowerWeaponEb>
  3174d2:	23d1      	movs	r3, #209
  3174d4:	00db      	lsls	r3, r3, #3
  3174d6:	2200      	movs	r2, #0
  3174d8:	50e2      	str	r2, [r4, r3]
  3174da:	bd10      	pop	{r4, pc}
