/* _ZN10Checkpoint13grabSceneNodeEiPPPv
 * Checkpoint::grabSceneNode(int, void***)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69713
 * Address: 0x0031dd9d  Size: 0x3a
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: Checkpoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69713
 * Status: analysis listing
 */

0031dd9c <_ZN10Checkpoint13grabSceneNodeEiPPPv>:
  31dd9c:	b570      	push	{r4, r5, r6, lr}
  31dd9e:	f011 ff33 	bl	32fc08 <_ZN14Transformation13grabSceneNodeEiPPPv>
  31dda2:	1c04      	adds	r4, r0, #0
  31dda4:	f0cb fba6 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  31dda8:	6802      	ldr	r2, [r0, #0]
  31ddaa:	4282      	cmp	r2, r0
  31ddac:	d011      	beq.n	31ddd2 <_ZN10Checkpoint13grabSceneNodeEiPPPv+0x36>
  31ddae:	1c13      	adds	r3, r2, #0
  31ddb0:	681b      	ldr	r3, [r3, #0]
  31ddb2:	4298      	cmp	r0, r3
  31ddb4:	d1fc      	bne.n	31ddb0 <_ZN10Checkpoint13grabSceneNodeEiPPPv+0x14>
  31ddb6:	6895      	ldr	r5, [r2, #8]
  31ddb8:	2100      	movs	r1, #0
  31ddba:	682b      	ldr	r3, [r5, #0]
  31ddbc:	1c28      	adds	r0, r5, #0
  31ddbe:	6b1b      	ldr	r3, [r3, #48]
  31ddc0:	4798      	blx	r3
  31ddc2:	682b      	ldr	r3, [r5, #0]
  31ddc4:	1c28      	adds	r0, r5, #0
  31ddc6:	6c5b      	ldr	r3, [r3, #68]
  31ddc8:	4798      	blx	r3
  31ddca:	6803      	ldr	r3, [r0, #0]
  31ddcc:	2101      	movs	r1, #1
  31ddce:	6c1b      	ldr	r3, [r3, #64]
  31ddd0:	4798      	blx	r3
  31ddd2:	1c20      	adds	r0, r4, #0
  31ddd4:	bd70      	pop	{r4, r5, r6, pc}
