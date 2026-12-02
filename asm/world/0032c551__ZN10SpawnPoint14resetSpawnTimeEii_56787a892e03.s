/* _ZN10SpawnPoint14resetSpawnTimeEii
 * SpawnPoint::resetSpawnTime(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68529
 * Address: 0x0032c551  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68529
 * Status: analysis listing
 */

0032c550 <_ZN10SpawnPoint14resetSpawnTimeEii>:
  32c550:	b570      	push	{r4, r5, r6, lr}
  32c552:	1c16      	adds	r6, r2, #0
  32c554:	1c0c      	adds	r4, r1, #0
  32c556:	1c05      	adds	r5, r0, #0
  32c558:	f176 fcf0 	bl	4a2f3c <_ZN6glitch2os10Randomizer4randEv>
  32c55c:	1b31      	subs	r1, r6, r4
  32c55e:	f752 ebe8 	blx	27ed30 <_stack+0x1fed30>
  32c562:	190c      	adds	r4, r1, r4
  32c564:	84ac      	strh	r4, [r5, #36]
  32c566:	bd70      	pop	{r4, r5, r6, pc}
