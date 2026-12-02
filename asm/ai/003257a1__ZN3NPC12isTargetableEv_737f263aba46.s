/* _ZN3NPC12isTargetableEv
 * NPC::isTargetable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59674
 * Address: 0x003257a1  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59674
 * Status: analysis listing
 */

003257a0 <_ZN3NPC12isTargetableEv>:
  3257a0:	b510      	push	{r4, lr}
  3257a2:	6802      	ldr	r2, [r0, #0]
  3257a4:	2388      	movs	r3, #136
  3257a6:	1c04      	adds	r4, r0, #0
  3257a8:	58d3      	ldr	r3, [r2, r3]
  3257aa:	4798      	blx	r3
  3257ac:	2800      	cmp	r0, #0
  3257ae:	d001      	beq.n	3257b4 <_ZN3NPC12isTargetableEv+0x14>
  3257b0:	2000      	movs	r0, #0
  3257b2:	bd10      	pop	{r4, pc}
  3257b4:	1c20      	adds	r0, r4, #0
  3257b6:	f778 fed7 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  3257ba:	2800      	cmp	r0, #0
  3257bc:	d003      	beq.n	3257c6 <_ZN3NPC12isTargetableEv+0x26>
  3257be:	88a0      	ldrh	r0, [r4, #4]
  3257c0:	0740      	lsls	r0, r0, #29
  3257c2:	0fc0      	lsrs	r0, r0, #31
  3257c4:	e7f5      	b.n	3257b2 <_ZN3NPC12isTargetableEv+0x12>
  3257c6:	1c20      	adds	r0, r4, #0
  3257c8:	302c      	adds	r0, #44
  3257ca:	2148      	movs	r1, #72
  3257cc:	f00f ff24 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3257d0:	2800      	cmp	r0, #0
  3257d2:	d0f4      	beq.n	3257be <_ZN3NPC12isTargetableEv+0x1e>
  3257d4:	e7ec      	b.n	3257b0 <_ZN3NPC12isTargetableEv+0x10>
