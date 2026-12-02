/* _ZN24AnimatorTreeNodeSnapShotD0Ev
 * AnimatorTreeNodeSnapShot::~AnimatorTreeNodeSnapShot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62097
 * Address: 0x00333b6d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeSnapShot
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62097
 * Status: analysis listing
 */

00333b6c <_ZN24AnimatorTreeNodeSnapShotD0Ev>:
  333b6c:	b570      	push	{r4, r5, r6, lr}
  333b6e:	4d0b      	ldr	r5, [pc, #44]	(333b9c <_ZN24AnimatorTreeNodeSnapShotD0Ev+0x30>)
  333b70:	4b0b      	ldr	r3, [pc, #44]	(333ba0 <_ZN24AnimatorTreeNodeSnapShotD0Ev+0x34>)
  333b72:	1c04      	adds	r4, r0, #0
  333b74:	447d      	add	r5, pc
  333b76:	58eb      	ldr	r3, [r5, r3]
  333b78:	3308      	adds	r3, #8
  333b7a:	6003      	str	r3, [r0, #0]
  333b7c:	6843      	ldr	r3, [r0, #4]
  333b7e:	681a      	ldr	r2, [r3, #0]
  333b80:	3a0c      	subs	r2, #12
  333b82:	6810      	ldr	r0, [r2, #0]
  333b84:	1818      	adds	r0, r3, r0
  333b86:	f74e fab1 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333b8a:	4b06      	ldr	r3, [pc, #24]	(333ba4 <_ZN24AnimatorTreeNodeSnapShotD0Ev+0x38>)
  333b8c:	1c20      	adds	r0, r4, #0
  333b8e:	58eb      	ldr	r3, [r5, r3]
  333b90:	3308      	adds	r3, #8
  333b92:	6023      	str	r3, [r4, #0]
  333b94:	f74d fc46 	bl	281424 <_ZdlPv>
  333b98:	1c20      	adds	r0, r4, #0
  333b9a:	bd70      	pop	{r4, r5, r6, pc}
  333b9c:	00340010 	.word	0x00340010
  333ba0:	000012b8 	.word	0x000012b8
  333ba4:	0000305c 	.word	0x0000305c
