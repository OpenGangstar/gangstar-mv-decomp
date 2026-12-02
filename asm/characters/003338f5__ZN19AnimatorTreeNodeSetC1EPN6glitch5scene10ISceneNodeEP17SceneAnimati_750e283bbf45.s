/* _ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti
 * AnimatorTreeNodeSet::AnimatorTreeNodeSet(glitch::scene::ISceneNode*, SceneAnimationSet*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57347
 * Address: 0x003338f5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeSet
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57347
 * Status: analysis listing
 */

003338f4 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>:
  3338f4:	b570      	push	{r4, r5, r6, lr}
  3338f6:	4b09      	ldr	r3, [pc, #36]	(33391c <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x28>)
  3338f8:	1c0d      	adds	r5, r1, #0
  3338fa:	4909      	ldr	r1, [pc, #36]	(333920 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x2c>)
  3338fc:	447b      	add	r3, pc
  3338fe:	1c04      	adds	r4, r0, #0
  333900:	5859      	ldr	r1, [r3, r1]
  333902:	3108      	adds	r1, #8
  333904:	6001      	str	r1, [r0, #0]
  333906:	1c10      	adds	r0, r2, #0
  333908:	f002 f87c 	bl	335a04 <_ZN17SceneAnimationSet26createSceneNodeAnimatorSetEv>
  33390c:	6060      	str	r0, [r4, #4]
  33390e:	6803      	ldr	r3, [r0, #0]
  333910:	1c29      	adds	r1, r5, #0
  333912:	6a9b      	ldr	r3, [r3, #40]
  333914:	4798      	blx	r3
  333916:	1c20      	adds	r0, r4, #0
  333918:	bd70      	pop	{r4, r5, r6, pc}
  33391a:	46c0      	nop			(mov r8, r8)
  33391c:	00340288 	.word	0x00340288
  333920:	00002788 	.word	0x00002788
