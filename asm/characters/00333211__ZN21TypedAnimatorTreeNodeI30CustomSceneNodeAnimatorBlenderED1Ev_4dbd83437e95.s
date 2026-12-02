/* _ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED1Ev
 * TypedAnimatorTreeNode<CustomSceneNodeAnimatorBlender>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52544
 * Address: 0x00333211  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52544
 * Status: analysis listing
 */

00333210 <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED1Ev>:
  333210:	b570      	push	{r4, r5, r6, lr}
  333212:	4c0a      	ldr	r4, [pc, #40]	(33323c <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED1Ev+0x2c>)
  333214:	4b0a      	ldr	r3, [pc, #40]	(333240 <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED1Ev+0x30>)
  333216:	1c05      	adds	r5, r0, #0
  333218:	447c      	add	r4, pc
  33321a:	58e3      	ldr	r3, [r4, r3]
  33321c:	3308      	adds	r3, #8
  33321e:	6003      	str	r3, [r0, #0]
  333220:	6843      	ldr	r3, [r0, #4]
  333222:	681a      	ldr	r2, [r3, #0]
  333224:	3a0c      	subs	r2, #12
  333226:	6810      	ldr	r0, [r2, #0]
  333228:	1818      	adds	r0, r3, r0
  33322a:	f74e ff5f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  33322e:	4b05      	ldr	r3, [pc, #20]	(333244 <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED1Ev+0x34>)
  333230:	1c28      	adds	r0, r5, #0
  333232:	58e3      	ldr	r3, [r4, r3]
  333234:	3308      	adds	r3, #8
  333236:	602b      	str	r3, [r5, #0]
  333238:	bd70      	pop	{r4, r5, r6, pc}
  33323a:	46c0      	nop			(mov r8, r8)
  33323c:	0034096c 	.word	0x0034096c
  333240:	00001234 	.word	0x00001234
  333244:	0000305c 	.word	0x0000305c
