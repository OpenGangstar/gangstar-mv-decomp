/* _ZN6Player18setLastUsedVehicleEP7Vehicle
 * Player::setLastUsedVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50004
 * Address: 0x0032a5f1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50004
 * Status: analysis listing
 */

0032a5f0 <_ZN6Player18setLastUsedVehicleEP7Vehicle>:
  32a5f0:	b570      	push	{r4, r5, r6, lr}
  32a5f2:	23e1      	movs	r3, #225
  32a5f4:	00db      	lsls	r3, r3, #3
  32a5f6:	1c04      	adds	r4, r0, #0
  32a5f8:	58c0      	ldr	r0, [r0, r3]
  32a5fa:	1c0d      	adds	r5, r1, #0
  32a5fc:	2800      	cmp	r0, #0
  32a5fe:	d007      	beq.n	32a610 <_ZN6Player18setLastUsedVehicleEP7Vehicle+0x20>
  32a600:	23c0      	movs	r3, #192
  32a602:	005b      	lsls	r3, r3, #1
  32a604:	58c3      	ldr	r3, [r0, r3]
  32a606:	03da      	lsls	r2, r3, #15
  32a608:	d502      	bpl.n	32a610 <_ZN6Player18setLastUsedVehicleEP7Vehicle+0x20>
  32a60a:	2100      	movs	r1, #0
  32a60c:	f01c fcc0 	bl	346f90 <_ZN7Vehicle4rentEb>
  32a610:	23e1      	movs	r3, #225
  32a612:	00db      	lsls	r3, r3, #3
  32a614:	50e5      	str	r5, [r4, r3]
  32a616:	bd70      	pop	{r4, r5, r6, pc}
