/* _ZN21TypedAnimatorTreeNodeI31CustomSceneNodeAnimatorSnapShotED1Ev
 * TypedAnimatorTreeNode<CustomSceneNodeAnimatorSnapShot>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58192
 * Address: 0x00333169  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58192
 * Status: analysis listing
 */

00333168 <_ZN21TypedAnimatorTreeNodeI31CustomSceneNodeAnimatorSnapShotED1Ev>:
  333168:	b570      	push	{r4, r5, r6, lr}
  33316a:	4c0a      	ldr	r4, [pc, #40]	(333194 <_ZN21TypedAnimatorTreeNodeI31CustomSceneNodeAnimatorSnapShotED1Ev+0x2c>)
  33316c:	4b0a      	ldr	r3, [pc, #40]	(333198 <_ZN21TypedAnimatorTreeNodeI31CustomSceneNodeAnimatorSnapShotED1Ev+0x30>)
  33316e:	1c05      	adds	r5, r0, #0
  333170:	447c      	add	r4, pc
  333172:	58e3      	ldr	r3, [r4, r3]
  333174:	3308      	adds	r3, #8
  333176:	6003      	str	r3, [r0, #0]
  333178:	6843      	ldr	r3, [r0, #4]
  33317a:	681a      	ldr	r2, [r3, #0]
  33317c:	3a0c      	subs	r2, #12
  33317e:	6810      	ldr	r0, [r2, #0]
  333180:	1818      	adds	r0, r3, r0
  333182:	f74e ffb3 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333186:	4b05      	ldr	r3, [pc, #20]	(33319c <_ZN21TypedAnimatorTreeNodeI31CustomSceneNodeAnimatorSnapShotED1Ev+0x34>)
  333188:	1c28      	adds	r0, r5, #0
  33318a:	58e3      	ldr	r3, [r4, r3]
  33318c:	3308      	adds	r3, #8
  33318e:	602b      	str	r3, [r5, #0]
  333190:	bd70      	pop	{r4, r5, r6, pc}
  333192:	46c0      	nop			(mov r8, r8)
  333194:	00340a14 	.word	0x00340a14
  333198:	000012b8 	.word	0x000012b8
  33319c:	0000305c 	.word	0x0000305c
