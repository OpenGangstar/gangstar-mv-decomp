/* _ZN16AnimatorTreeNodeD0Ev
 * AnimatorTreeNode::~AnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58997
 * Address: 0x00333925  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNode
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58997
 * Status: analysis listing
 */

00333924 <_ZN16AnimatorTreeNodeD0Ev>:
  333924:	b510      	push	{r4, lr}
  333926:	4b05      	ldr	r3, [pc, #20]	(33393c <_ZN16AnimatorTreeNodeD0Ev+0x18>)
  333928:	4a05      	ldr	r2, [pc, #20]	(333940 <_ZN16AnimatorTreeNodeD0Ev+0x1c>)
  33392a:	1c04      	adds	r4, r0, #0
  33392c:	447b      	add	r3, pc
  33392e:	589a      	ldr	r2, [r3, r2]
  333930:	3208      	adds	r2, #8
  333932:	6002      	str	r2, [r0, #0]
  333934:	f74d fd76 	bl	281424 <_ZdlPv>
  333938:	1c20      	adds	r0, r4, #0
  33393a:	bd10      	pop	{r4, pc}
  33393c:	00340258 	.word	0x00340258
  333940:	0000305c 	.word	0x0000305c
