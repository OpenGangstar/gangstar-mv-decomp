/* _ZN9Character16turnTowardTargetEf
 * Character::turnTowardTarget(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55283
 * Address: 0x00313551  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55283
 * Status: analysis listing
 */

00313550 <_ZN9Character16turnTowardTargetEf>:
  313550:	b570      	push	{r4, r5, r6, lr}
  313552:	4d08      	ldr	r5, [pc, #32]	(313574 <_ZN9Character16turnTowardTargetEf+0x24>)
  313554:	1c0e      	adds	r6, r1, #0
  313556:	1c04      	adds	r4, r0, #0
  313558:	5941      	ldr	r1, [r0, r5]
  31355a:	2900      	cmp	r1, #0
  31355c:	d003      	beq.n	313566 <_ZN9Character16turnTowardTargetEf+0x16>
  31355e:	f7f9 fe3b 	bl	30d1d8 <_ZNK9Character14isFacingTargetEP11LevelObject>
  313562:	2800      	cmp	r0, #0
  313564:	d000      	beq.n	313568 <_ZN9Character16turnTowardTargetEf+0x18>
  313566:	bd70      	pop	{r4, r5, r6, pc}
  313568:	5961      	ldr	r1, [r4, r5]
  31356a:	1c20      	adds	r0, r4, #0
  31356c:	1c32      	adds	r2, r6, #0
  31356e:	f7ff ff5f 	bl	313430 <_ZN9Character16turnTowardTargetEP11LevelObjectf>
  313572:	e7f8      	b.n	313566 <_ZN9Character16turnTowardTargetEf+0x16>
  313574:	0000064c 	.word	0x0000064c
