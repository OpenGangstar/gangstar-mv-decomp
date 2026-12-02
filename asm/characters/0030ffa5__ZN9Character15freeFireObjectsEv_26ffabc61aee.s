/* _ZN9Character15freeFireObjectsEv
 * Character::freeFireObjects()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66625
 * Address: 0x0030ffa5  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66625
 * Status: analysis listing
 */

0030ffa4 <_ZN9Character15freeFireObjectsEv>:
  30ffa4:	b570      	push	{r4, r5, r6, lr}
  30ffa6:	4b0d      	ldr	r3, [pc, #52]	(30ffdc <_ZN9Character15freeFireObjectsEv+0x38>)
  30ffa8:	4a0d      	ldr	r2, [pc, #52]	(30ffe0 <_ZN9Character15freeFireObjectsEv+0x3c>)
  30ffaa:	1c04      	adds	r4, r0, #0
  30ffac:	447b      	add	r3, pc
  30ffae:	589b      	ldr	r3, [r3, r2]
  30ffb0:	781b      	ldrb	r3, [r3, #0]
  30ffb2:	2b00      	cmp	r3, #0
  30ffb4:	d011      	beq.n	30ffda <_ZN9Character15freeFireObjectsEv+0x36>
  30ffb6:	4d0b      	ldr	r5, [pc, #44]	(30ffe4 <_ZN9Character15freeFireObjectsEv+0x40>)
  30ffb8:	4e0b      	ldr	r6, [pc, #44]	(30ffe8 <_ZN9Character15freeFireObjectsEv+0x44>)
  30ffba:	f7a3 fcb5 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  30ffbe:	59a1      	ldr	r1, [r4, r6]
  30ffc0:	5962      	ldr	r2, [r4, r5]
  30ffc2:	f7a3 fa45 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  30ffc6:	5960      	ldr	r0, [r4, r5]
  30ffc8:	2301      	movs	r3, #1
  30ffca:	425b      	negs	r3, r3
  30ffcc:	51a3      	str	r3, [r4, r6]
  30ffce:	6803      	ldr	r3, [r0, #0]
  30ffd0:	2100      	movs	r1, #0
  30ffd2:	6c9b      	ldr	r3, [r3, #72]
  30ffd4:	4798      	blx	r3
  30ffd6:	2300      	movs	r3, #0
  30ffd8:	5163      	str	r3, [r4, r5]
  30ffda:	bd70      	pop	{r4, r5, r6, pc}
  30ffdc:	00363bd8 	.word	0x00363bd8
  30ffe0:	00001da4 	.word	0x00001da4
  30ffe4:	000004c4 	.word	0x000004c4
  30ffe8:	0000066c 	.word	0x0000066c
