/* _ZN19AnimatorTreeNodeSetD1Ev
 * AnimatorTreeNodeSet::~AnimatorTreeNodeSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72166
 * Address: 0x003331a1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeSet
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72166
 * Status: analysis listing
 */

003331a0 <_ZN19AnimatorTreeNodeSetD1Ev>:
  3331a0:	b570      	push	{r4, r5, r6, lr}
  3331a2:	4c0a      	ldr	r4, [pc, #40]	(3331cc <_ZN19AnimatorTreeNodeSetD1Ev+0x2c>)
  3331a4:	4b0a      	ldr	r3, [pc, #40]	(3331d0 <_ZN19AnimatorTreeNodeSetD1Ev+0x30>)
  3331a6:	1c05      	adds	r5, r0, #0
  3331a8:	447c      	add	r4, pc
  3331aa:	58e3      	ldr	r3, [r4, r3]
  3331ac:	3308      	adds	r3, #8
  3331ae:	6003      	str	r3, [r0, #0]
  3331b0:	6843      	ldr	r3, [r0, #4]
  3331b2:	681a      	ldr	r2, [r3, #0]
  3331b4:	3a0c      	subs	r2, #12
  3331b6:	6810      	ldr	r0, [r2, #0]
  3331b8:	1818      	adds	r0, r3, r0
  3331ba:	f74e ff97 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3331be:	4b05      	ldr	r3, [pc, #20]	(3331d4 <_ZN19AnimatorTreeNodeSetD1Ev+0x34>)
  3331c0:	1c28      	adds	r0, r5, #0
  3331c2:	58e3      	ldr	r3, [r4, r3]
  3331c4:	3308      	adds	r3, #8
  3331c6:	602b      	str	r3, [r5, #0]
  3331c8:	bd70      	pop	{r4, r5, r6, pc}
  3331ca:	46c0      	nop			(mov r8, r8)
  3331cc:	003409dc 	.word	0x003409dc
  3331d0:	00001ddc 	.word	0x00001ddc
  3331d4:	0000305c 	.word	0x0000305c
