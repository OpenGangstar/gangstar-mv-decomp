/* _ZN16AnimatorTreeNodeD1Ev
 * AnimatorTreeNode::~AnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57159
 * Address: 0x00332aad  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNode
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57159
 * Status: analysis listing
 */

00332aac <_ZN16AnimatorTreeNodeD1Ev>:
  332aac:	4b03      	ldr	r3, [pc, #12]	(332abc <_ZN16AnimatorTreeNodeD1Ev+0x10>)
  332aae:	4a04      	ldr	r2, [pc, #16]	(332ac0 <_ZN16AnimatorTreeNodeD1Ev+0x14>)
  332ab0:	447b      	add	r3, pc
  332ab2:	589a      	ldr	r2, [r3, r2]
  332ab4:	3208      	adds	r2, #8
  332ab6:	6002      	str	r2, [r0, #0]
  332ab8:	4770      	bx	lr
  332aba:	46c0      	nop			(mov r8, r8)
  332abc:	003410d4 	.word	0x003410d4
  332ac0:	0000305c 	.word	0x0000305c
