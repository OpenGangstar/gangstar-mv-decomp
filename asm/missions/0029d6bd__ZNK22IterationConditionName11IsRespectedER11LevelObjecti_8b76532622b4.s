/* _ZNK22IterationConditionName11IsRespectedER11LevelObjecti
 * IterationConditionName::IsRespected(LevelObject&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56242
 * Address: 0x0029d6bd  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:IterationConditionName; source-marker subsystem differs:world
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56242
 * Status: analysis listing
 */

0029d6bc <_ZNK22IterationConditionName11IsRespectedER11LevelObjecti>:
  29d6bc:	b510      	push	{r4, lr}
  29d6be:	69c9      	ldr	r1, [r1, #28]
  29d6c0:	1c03      	adds	r3, r0, #0
  29d6c2:	2000      	movs	r0, #0
  29d6c4:	2900      	cmp	r1, #0
  29d6c6:	d004      	beq.n	29d6d2 <_ZNK22IterationConditionName11IsRespectedER11LevelObjecti+0x16>
  29d6c8:	6858      	ldr	r0, [r3, #4]
  29d6ca:	f7e1 e8c8 	blx	27e85c <_stack+0x1fe85c>
  29d6ce:	4243      	negs	r3, r0
  29d6d0:	4158      	adcs	r0, r3
  29d6d2:	bd10      	pop	{r4, pc}
