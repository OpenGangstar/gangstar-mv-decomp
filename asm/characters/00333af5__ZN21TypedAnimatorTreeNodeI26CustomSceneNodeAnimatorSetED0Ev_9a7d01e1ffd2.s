/* _ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED0Ev
 * TypedAnimatorTreeNode<CustomSceneNodeAnimatorSet>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49723
 * Address: 0x00333af5  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49723
 * Status: analysis listing
 */

00333af4 <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED0Ev>:
  333af4:	b570      	push	{r4, r5, r6, lr}
  333af6:	4d0b      	ldr	r5, [pc, #44]	(333b24 <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED0Ev+0x30>)
  333af8:	4b0b      	ldr	r3, [pc, #44]	(333b28 <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED0Ev+0x34>)
  333afa:	1c04      	adds	r4, r0, #0
  333afc:	447d      	add	r5, pc
  333afe:	58eb      	ldr	r3, [r5, r3]
  333b00:	3308      	adds	r3, #8
  333b02:	6003      	str	r3, [r0, #0]
  333b04:	6843      	ldr	r3, [r0, #4]
  333b06:	681a      	ldr	r2, [r3, #0]
  333b08:	3a0c      	subs	r2, #12
  333b0a:	6810      	ldr	r0, [r2, #0]
  333b0c:	1818      	adds	r0, r3, r0
  333b0e:	f74e faed 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333b12:	4b06      	ldr	r3, [pc, #24]	(333b2c <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED0Ev+0x38>)
  333b14:	1c20      	adds	r0, r4, #0
  333b16:	58eb      	ldr	r3, [r5, r3]
  333b18:	3308      	adds	r3, #8
  333b1a:	6023      	str	r3, [r4, #0]
  333b1c:	f74d fc82 	bl	281424 <_ZdlPv>
  333b20:	1c20      	adds	r0, r4, #0
  333b22:	bd70      	pop	{r4, r5, r6, pc}
  333b24:	00340088 	.word	0x00340088
  333b28:	00001ddc 	.word	0x00001ddc
  333b2c:	0000305c 	.word	0x0000305c
