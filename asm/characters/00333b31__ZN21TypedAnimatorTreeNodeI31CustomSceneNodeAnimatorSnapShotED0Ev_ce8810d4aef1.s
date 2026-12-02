/* _ZN21TypedAnimatorTreeNodeI31CustomSceneNodeAnimatorSnapShotED0Ev
 * TypedAnimatorTreeNode<CustomSceneNodeAnimatorSnapShot>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62943
 * Address: 0x00333b31  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62943
 * Status: analysis listing
 */

00333b30 <_ZN21TypedAnimatorTreeNodeI31CustomSceneNodeAnimatorSnapShotED0Ev>:
  333b30:	b570      	push	{r4, r5, r6, lr}
  333b32:	4d0b      	ldr	r5, [pc, #44]	(333b60 <_ZN21TypedAnimatorTreeNodeI31CustomSceneNodeAnimatorSnapShotED0Ev+0x30>)
  333b34:	4b0b      	ldr	r3, [pc, #44]	(333b64 <_ZN21TypedAnimatorTreeNodeI31CustomSceneNodeAnimatorSnapShotED0Ev+0x34>)
  333b36:	1c04      	adds	r4, r0, #0
  333b38:	447d      	add	r5, pc
  333b3a:	58eb      	ldr	r3, [r5, r3]
  333b3c:	3308      	adds	r3, #8
  333b3e:	6003      	str	r3, [r0, #0]
  333b40:	6843      	ldr	r3, [r0, #4]
  333b42:	681a      	ldr	r2, [r3, #0]
  333b44:	3a0c      	subs	r2, #12
  333b46:	6810      	ldr	r0, [r2, #0]
  333b48:	1818      	adds	r0, r3, r0
  333b4a:	f74e facf 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333b4e:	4b06      	ldr	r3, [pc, #24]	(333b68 <_ZN21TypedAnimatorTreeNodeI31CustomSceneNodeAnimatorSnapShotED0Ev+0x38>)
  333b50:	1c20      	adds	r0, r4, #0
  333b52:	58eb      	ldr	r3, [r5, r3]
  333b54:	3308      	adds	r3, #8
  333b56:	6023      	str	r3, [r4, #0]
  333b58:	f74d fc64 	bl	281424 <_ZdlPv>
  333b5c:	1c20      	adds	r0, r4, #0
  333b5e:	bd70      	pop	{r4, r5, r6, pc}
  333b60:	0034004c 	.word	0x0034004c
  333b64:	000012b8 	.word	0x000012b8
  333b68:	0000305c 	.word	0x0000305c
