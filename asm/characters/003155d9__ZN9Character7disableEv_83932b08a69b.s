/* _ZN9Character7disableEv
 * Character::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47483
 * Address: 0x003155d9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47483
 * Status: analysis listing
 */

003155d8 <_ZN9Character7disableEv>:
  3155d8:	b510      	push	{r4, lr}
  3155da:	1c04      	adds	r4, r0, #0
  3155dc:	f78a f8a0 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  3155e0:	2800      	cmp	r0, #0
  3155e2:	d00a      	beq.n	3155fa <_ZN9Character7disableEv+0x22>
  3155e4:	1c20      	adds	r0, r4, #0
  3155e6:	f7ff fe1d 	bl	315224 <_ZN9Character15reparentToWorldEv>
  3155ea:	1c20      	adds	r0, r4, #0
  3155ec:	f78c fab0 	bl	2a1b50 <_ZN11LevelObject7disableEv>
  3155f0:	6822      	ldr	r2, [r4, #0]
  3155f2:	23b4      	movs	r3, #180
  3155f4:	1c20      	adds	r0, r4, #0
  3155f6:	58d3      	ldr	r3, [r2, r3]
  3155f8:	4798      	blx	r3
  3155fa:	bd10      	pop	{r4, pc}
