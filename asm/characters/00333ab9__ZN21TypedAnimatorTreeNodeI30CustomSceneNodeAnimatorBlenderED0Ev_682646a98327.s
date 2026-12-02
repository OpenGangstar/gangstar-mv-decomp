/* _ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED0Ev
 * TypedAnimatorTreeNode<CustomSceneNodeAnimatorBlender>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48888
 * Address: 0x00333ab9  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48888
 * Status: analysis listing
 */

00333ab8 <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED0Ev>:
  333ab8:	b570      	push	{r4, r5, r6, lr}
  333aba:	4d0b      	ldr	r5, [pc, #44]	(333ae8 <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED0Ev+0x30>)
  333abc:	4b0b      	ldr	r3, [pc, #44]	(333aec <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED0Ev+0x34>)
  333abe:	1c04      	adds	r4, r0, #0
  333ac0:	447d      	add	r5, pc
  333ac2:	58eb      	ldr	r3, [r5, r3]
  333ac4:	3308      	adds	r3, #8
  333ac6:	6003      	str	r3, [r0, #0]
  333ac8:	6843      	ldr	r3, [r0, #4]
  333aca:	681a      	ldr	r2, [r3, #0]
  333acc:	3a0c      	subs	r2, #12
  333ace:	6810      	ldr	r0, [r2, #0]
  333ad0:	1818      	adds	r0, r3, r0
  333ad2:	f74e fb0b 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333ad6:	4b06      	ldr	r3, [pc, #24]	(333af0 <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED0Ev+0x38>)
  333ad8:	1c20      	adds	r0, r4, #0
  333ada:	58eb      	ldr	r3, [r5, r3]
  333adc:	3308      	adds	r3, #8
  333ade:	6023      	str	r3, [r4, #0]
  333ae0:	f74d fca0 	bl	281424 <_ZdlPv>
  333ae4:	1c20      	adds	r0, r4, #0
  333ae6:	bd70      	pop	{r4, r5, r6, pc}
  333ae8:	003400c4 	.word	0x003400c4
  333aec:	00001234 	.word	0x00001234
  333af0:	0000305c 	.word	0x0000305c
