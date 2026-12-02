/* _ZN6Player22addCurrentJumpDistanceEf
 * Player::addCurrentJumpDistance(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52951
 * Address: 0x003276bd  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52951
 * Status: analysis listing
 */

003276bc <_ZN6Player22addCurrentJumpDistanceEf>:
  3276bc:	b570      	push	{r4, r5, r6, lr}
  3276be:	4c06      	ldr	r4, [pc, #24]	(3276d8 <_ZN6Player22addCurrentJumpDistanceEf+0x1c>)
  3276c0:	1c05      	adds	r5, r0, #0
  3276c2:	1c0e      	adds	r6, r1, #0
  3276c4:	5900      	ldr	r0, [r0, r4]
  3276c6:	f757 eb64 	blx	27ed90 <_stack+0x1fed90>
  3276ca:	1c31      	adds	r1, r6, #0
  3276cc:	f757 ec86 	blx	27efdc <_stack+0x1fefdc>
  3276d0:	f757 e960 	blx	27e994 <_stack+0x1fe994>
  3276d4:	5128      	str	r0, [r5, r4]
  3276d6:	bd70      	pop	{r4, r5, r6, pc}
  3276d8:	000007b4 	.word	0x000007b4
