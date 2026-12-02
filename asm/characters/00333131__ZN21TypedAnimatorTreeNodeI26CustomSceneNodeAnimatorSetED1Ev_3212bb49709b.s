/* _ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED1Ev
 * TypedAnimatorTreeNode<CustomSceneNodeAnimatorSet>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55244
 * Address: 0x00333131  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55244
 * Status: analysis listing
 */

00333130 <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED1Ev>:
  333130:	b570      	push	{r4, r5, r6, lr}
  333132:	4c0a      	ldr	r4, [pc, #40]	(33315c <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED1Ev+0x2c>)
  333134:	4b0a      	ldr	r3, [pc, #40]	(333160 <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED1Ev+0x30>)
  333136:	1c05      	adds	r5, r0, #0
  333138:	447c      	add	r4, pc
  33313a:	58e3      	ldr	r3, [r4, r3]
  33313c:	3308      	adds	r3, #8
  33313e:	6003      	str	r3, [r0, #0]
  333140:	6843      	ldr	r3, [r0, #4]
  333142:	681a      	ldr	r2, [r3, #0]
  333144:	3a0c      	subs	r2, #12
  333146:	6810      	ldr	r0, [r2, #0]
  333148:	1818      	adds	r0, r3, r0
  33314a:	f74e ffcf 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  33314e:	4b05      	ldr	r3, [pc, #20]	(333164 <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED1Ev+0x34>)
  333150:	1c28      	adds	r0, r5, #0
  333152:	58e3      	ldr	r3, [r4, r3]
  333154:	3308      	adds	r3, #8
  333156:	602b      	str	r3, [r5, #0]
  333158:	bd70      	pop	{r4, r5, r6, pc}
  33315a:	46c0      	nop			(mov r8, r8)
  33315c:	00340a4c 	.word	0x00340a4c
  333160:	00001ddc 	.word	0x00001ddc
  333164:	0000305c 	.word	0x0000305c
