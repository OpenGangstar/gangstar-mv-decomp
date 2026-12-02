/* _ZN24AnimatorTreeNodeSnapShotD1Ev
 * AnimatorTreeNodeSnapShot::~AnimatorTreeNodeSnapShot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64058
 * Address: 0x003331d9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeSnapShot
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64058
 * Status: analysis listing
 */

003331d8 <_ZN24AnimatorTreeNodeSnapShotD1Ev>:
  3331d8:	b570      	push	{r4, r5, r6, lr}
  3331da:	4c0a      	ldr	r4, [pc, #40]	(333204 <_ZN24AnimatorTreeNodeSnapShotD1Ev+0x2c>)
  3331dc:	4b0a      	ldr	r3, [pc, #40]	(333208 <_ZN24AnimatorTreeNodeSnapShotD1Ev+0x30>)
  3331de:	1c05      	adds	r5, r0, #0
  3331e0:	447c      	add	r4, pc
  3331e2:	58e3      	ldr	r3, [r4, r3]
  3331e4:	3308      	adds	r3, #8
  3331e6:	6003      	str	r3, [r0, #0]
  3331e8:	6843      	ldr	r3, [r0, #4]
  3331ea:	681a      	ldr	r2, [r3, #0]
  3331ec:	3a0c      	subs	r2, #12
  3331ee:	6810      	ldr	r0, [r2, #0]
  3331f0:	1818      	adds	r0, r3, r0
  3331f2:	f74e ff7b 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3331f6:	4b05      	ldr	r3, [pc, #20]	(33320c <_ZN24AnimatorTreeNodeSnapShotD1Ev+0x34>)
  3331f8:	1c28      	adds	r0, r5, #0
  3331fa:	58e3      	ldr	r3, [r4, r3]
  3331fc:	3308      	adds	r3, #8
  3331fe:	602b      	str	r3, [r5, #0]
  333200:	bd70      	pop	{r4, r5, r6, pc}
  333202:	46c0      	nop			(mov r8, r8)
  333204:	003409a4 	.word	0x003409a4
  333208:	000012b8 	.word	0x000012b8
  33320c:	0000305c 	.word	0x0000305c
