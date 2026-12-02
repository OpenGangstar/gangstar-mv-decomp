/* _ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_E24AnimatorTreeNodeSnapShotED1Ev
 * AnimatorTreeNodeBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeSnapShot>::~AnimatorTreeNodeBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58936
 * Address: 0x00333cf9  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58936
 * Status: analysis listing
 */

00333cf8 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_E24AnimatorTreeNodeSnapShotED1Ev>:
  333cf8:	b570      	push	{r4, r5, r6, lr}
  333cfa:	4d14      	ldr	r5, [pc, #80]	(333d4c <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_E24AnimatorTreeNodeSnapShotED1Ev+0x54>)
  333cfc:	4b14      	ldr	r3, [pc, #80]	(333d50 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_E24AnimatorTreeNodeSnapShotED1Ev+0x58>)
  333cfe:	1c04      	adds	r4, r0, #0
  333d00:	447d      	add	r5, pc
  333d02:	58eb      	ldr	r3, [r5, r3]
  333d04:	4e13      	ldr	r6, [pc, #76]	(333d54 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_E24AnimatorTreeNodeSnapShotED1Ev+0x5c>)
  333d06:	3308      	adds	r3, #8
  333d08:	6003      	str	r3, [r0, #0]
  333d0a:	4b13      	ldr	r3, [pc, #76]	(333d58 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_E24AnimatorTreeNodeSnapShotED1Ev+0x60>)
  333d0c:	58eb      	ldr	r3, [r5, r3]
  333d0e:	3308      	adds	r3, #8
  333d10:	6203      	str	r3, [r0, #32]
  333d12:	6a43      	ldr	r3, [r0, #36]
  333d14:	681a      	ldr	r2, [r3, #0]
  333d16:	3a0c      	subs	r2, #12
  333d18:	6810      	ldr	r0, [r2, #0]
  333d1a:	1818      	adds	r0, r3, r0
  333d1c:	f74e f9e6 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333d20:	59ae      	ldr	r6, [r5, r6]
  333d22:	1c20      	adds	r0, r4, #0
  333d24:	3008      	adds	r0, #8
  333d26:	3608      	adds	r6, #8
  333d28:	6226      	str	r6, [r4, #32]
  333d2a:	f7ff ffa3 	bl	333c74 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev>
  333d2e:	4b0b      	ldr	r3, [pc, #44]	(333d5c <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_E24AnimatorTreeNodeSnapShotED1Ev+0x64>)
  333d30:	58eb      	ldr	r3, [r5, r3]
  333d32:	3308      	adds	r3, #8
  333d34:	6023      	str	r3, [r4, #0]
  333d36:	6863      	ldr	r3, [r4, #4]
  333d38:	681a      	ldr	r2, [r3, #0]
  333d3a:	3a0c      	subs	r2, #12
  333d3c:	6810      	ldr	r0, [r2, #0]
  333d3e:	1818      	adds	r0, r3, r0
  333d40:	f74e f9d4 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333d44:	6026      	str	r6, [r4, #0]
  333d46:	1c20      	adds	r0, r4, #0
  333d48:	bd70      	pop	{r4, r5, r6, pc}
  333d4a:	46c0      	nop			(mov r8, r8)
  333d4c:	0033fe84 	.word	0x0033fe84
  333d50:	00002f80 	.word	0x00002f80
  333d54:	0000305c 	.word	0x0000305c
  333d58:	000012b8 	.word	0x000012b8
  333d5c:	00001234 	.word	0x00001234
