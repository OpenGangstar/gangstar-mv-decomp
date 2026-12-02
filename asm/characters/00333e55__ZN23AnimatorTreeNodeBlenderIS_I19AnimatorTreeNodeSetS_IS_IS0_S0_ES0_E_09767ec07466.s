/* _ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EE24AnimatorTreeNodeSnapShotED1Ev
 * AnimatorTreeNodeBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeSet> >, AnimatorTreeNodeSnapShot>::~AnimatorTreeNodeBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53908
 * Address: 0x00333e55  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53908
 * Status: analysis listing
 */

00333e54 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EE24AnimatorTreeNodeSnapShotED1Ev>:
  333e54:	b570      	push	{r4, r5, r6, lr}
  333e56:	4d14      	ldr	r5, [pc, #80]	(333ea8 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EE24AnimatorTreeNodeSnapShotED1Ev+0x54>)
  333e58:	4b14      	ldr	r3, [pc, #80]	(333eac <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EE24AnimatorTreeNodeSnapShotED1Ev+0x58>)
  333e5a:	1c04      	adds	r4, r0, #0
  333e5c:	447d      	add	r5, pc
  333e5e:	58eb      	ldr	r3, [r5, r3]
  333e60:	4e13      	ldr	r6, [pc, #76]	(333eb0 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EE24AnimatorTreeNodeSnapShotED1Ev+0x5c>)
  333e62:	3308      	adds	r3, #8
  333e64:	6003      	str	r3, [r0, #0]
  333e66:	4b13      	ldr	r3, [pc, #76]	(333eb4 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EE24AnimatorTreeNodeSnapShotED1Ev+0x60>)
  333e68:	58eb      	ldr	r3, [r5, r3]
  333e6a:	3308      	adds	r3, #8
  333e6c:	6403      	str	r3, [r0, #64]
  333e6e:	6c43      	ldr	r3, [r0, #68]
  333e70:	681a      	ldr	r2, [r3, #0]
  333e72:	3a0c      	subs	r2, #12
  333e74:	6810      	ldr	r0, [r2, #0]
  333e76:	1818      	adds	r0, r3, r0
  333e78:	f74e f938 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333e7c:	59ae      	ldr	r6, [r5, r6]
  333e7e:	1c20      	adds	r0, r4, #0
  333e80:	3008      	adds	r0, #8
  333e82:	3608      	adds	r6, #8
  333e84:	6426      	str	r6, [r4, #64]
  333e86:	f7ff ffa9 	bl	333ddc <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EED1Ev>
  333e8a:	4b0b      	ldr	r3, [pc, #44]	(333eb8 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EE24AnimatorTreeNodeSnapShotED1Ev+0x64>)
  333e8c:	58eb      	ldr	r3, [r5, r3]
  333e8e:	3308      	adds	r3, #8
  333e90:	6023      	str	r3, [r4, #0]
  333e92:	6863      	ldr	r3, [r4, #4]
  333e94:	681a      	ldr	r2, [r3, #0]
  333e96:	3a0c      	subs	r2, #12
  333e98:	6810      	ldr	r0, [r2, #0]
  333e9a:	1818      	adds	r0, r3, r0
  333e9c:	f74e f926 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333ea0:	6026      	str	r6, [r4, #0]
  333ea2:	1c20      	adds	r0, r4, #0
  333ea4:	bd70      	pop	{r4, r5, r6, pc}
  333ea6:	46c0      	nop			(mov r8, r8)
  333ea8:	0033fd28 	.word	0x0033fd28
  333eac:	00002b30 	.word	0x00002b30
  333eb0:	0000305c 	.word	0x0000305c
  333eb4:	000012b8 	.word	0x000012b8
  333eb8:	00001234 	.word	0x00001234
