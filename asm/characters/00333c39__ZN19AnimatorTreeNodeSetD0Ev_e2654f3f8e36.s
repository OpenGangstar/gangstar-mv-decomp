/* _ZN19AnimatorTreeNodeSetD0Ev
 * AnimatorTreeNodeSet::~AnimatorTreeNodeSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63610
 * Address: 0x00333c39  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeSet
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63610
 * Status: analysis listing
 */

00333c38 <_ZN19AnimatorTreeNodeSetD0Ev>:
  333c38:	b570      	push	{r4, r5, r6, lr}
  333c3a:	4d0b      	ldr	r5, [pc, #44]	(333c68 <_ZN19AnimatorTreeNodeSetD0Ev+0x30>)
  333c3c:	4b0b      	ldr	r3, [pc, #44]	(333c6c <_ZN19AnimatorTreeNodeSetD0Ev+0x34>)
  333c3e:	1c04      	adds	r4, r0, #0
  333c40:	447d      	add	r5, pc
  333c42:	58eb      	ldr	r3, [r5, r3]
  333c44:	3308      	adds	r3, #8
  333c46:	6003      	str	r3, [r0, #0]
  333c48:	6843      	ldr	r3, [r0, #4]
  333c4a:	681a      	ldr	r2, [r3, #0]
  333c4c:	3a0c      	subs	r2, #12
  333c4e:	6810      	ldr	r0, [r2, #0]
  333c50:	1818      	adds	r0, r3, r0
  333c52:	f74e fa4b 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333c56:	4b06      	ldr	r3, [pc, #24]	(333c70 <_ZN19AnimatorTreeNodeSetD0Ev+0x38>)
  333c58:	1c20      	adds	r0, r4, #0
  333c5a:	58eb      	ldr	r3, [r5, r3]
  333c5c:	3308      	adds	r3, #8
  333c5e:	6023      	str	r3, [r4, #0]
  333c60:	f74d fbe0 	bl	281424 <_ZdlPv>
  333c64:	1c20      	adds	r0, r4, #0
  333c66:	bd70      	pop	{r4, r5, r6, pc}
  333c68:	0033ff44 	.word	0x0033ff44
  333c6c:	00001ddc 	.word	0x00001ddc
  333c70:	0000305c 	.word	0x0000305c
