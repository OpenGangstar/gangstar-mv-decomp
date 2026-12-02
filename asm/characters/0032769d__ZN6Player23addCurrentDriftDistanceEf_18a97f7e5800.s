/* _ZN6Player23addCurrentDriftDistanceEf
 * Player::addCurrentDriftDistance(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64653
 * Address: 0x0032769d  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64653
 * Status: analysis listing
 */

0032769c <_ZN6Player23addCurrentDriftDistanceEf>:
  32769c:	b570      	push	{r4, r5, r6, lr}
  32769e:	24f6      	movs	r4, #246
  3276a0:	00e4      	lsls	r4, r4, #3
  3276a2:	1c05      	adds	r5, r0, #0
  3276a4:	1c0e      	adds	r6, r1, #0
  3276a6:	5900      	ldr	r0, [r0, r4]
  3276a8:	f757 eb72 	blx	27ed90 <_stack+0x1fed90>
  3276ac:	1c31      	adds	r1, r6, #0
  3276ae:	f757 ec96 	blx	27efdc <_stack+0x1fefdc>
  3276b2:	f757 e970 	blx	27e994 <_stack+0x1fe994>
  3276b6:	5128      	str	r0, [r5, r4]
  3276b8:	bd70      	pop	{r4, r5, r6, pc}
