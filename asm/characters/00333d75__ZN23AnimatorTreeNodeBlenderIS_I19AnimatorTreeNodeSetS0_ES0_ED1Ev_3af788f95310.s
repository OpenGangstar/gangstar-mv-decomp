/* _ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev
 * AnimatorTreeNodeBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeSet>::~AnimatorTreeNodeBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48625
 * Address: 0x00333d75  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48625
 * Status: analysis listing
 */

00333d74 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev>:
  333d74:	b570      	push	{r4, r5, r6, lr}
  333d76:	4d14      	ldr	r5, [pc, #80]	(333dc8 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev+0x54>)
  333d78:	4b14      	ldr	r3, [pc, #80]	(333dcc <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev+0x58>)
  333d7a:	1c04      	adds	r4, r0, #0
  333d7c:	447d      	add	r5, pc
  333d7e:	58eb      	ldr	r3, [r5, r3]
  333d80:	4e13      	ldr	r6, [pc, #76]	(333dd0 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev+0x5c>)
  333d82:	3308      	adds	r3, #8
  333d84:	6003      	str	r3, [r0, #0]
  333d86:	4b13      	ldr	r3, [pc, #76]	(333dd4 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev+0x60>)
  333d88:	58eb      	ldr	r3, [r5, r3]
  333d8a:	3308      	adds	r3, #8
  333d8c:	6203      	str	r3, [r0, #32]
  333d8e:	6a43      	ldr	r3, [r0, #36]
  333d90:	681a      	ldr	r2, [r3, #0]
  333d92:	3a0c      	subs	r2, #12
  333d94:	6810      	ldr	r0, [r2, #0]
  333d96:	1818      	adds	r0, r3, r0
  333d98:	f74e f9a8 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333d9c:	59ae      	ldr	r6, [r5, r6]
  333d9e:	1c20      	adds	r0, r4, #0
  333da0:	3008      	adds	r0, #8
  333da2:	3608      	adds	r6, #8
  333da4:	6226      	str	r6, [r4, #32]
  333da6:	f7ff ff65 	bl	333c74 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev>
  333daa:	4b0b      	ldr	r3, [pc, #44]	(333dd8 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev+0x64>)
  333dac:	58eb      	ldr	r3, [r5, r3]
  333dae:	3308      	adds	r3, #8
  333db0:	6023      	str	r3, [r4, #0]
  333db2:	6863      	ldr	r3, [r4, #4]
  333db4:	681a      	ldr	r2, [r3, #0]
  333db6:	3a0c      	subs	r2, #12
  333db8:	6810      	ldr	r0, [r2, #0]
  333dba:	1818      	adds	r0, r3, r0
  333dbc:	f74e f996 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333dc0:	6026      	str	r6, [r4, #0]
  333dc2:	1c20      	adds	r0, r4, #0
  333dc4:	bd70      	pop	{r4, r5, r6, pc}
  333dc6:	46c0      	nop			(mov r8, r8)
  333dc8:	0033fe08 	.word	0x0033fe08
  333dcc:	000033c8 	.word	0x000033c8
  333dd0:	0000305c 	.word	0x0000305c
  333dd4:	00001ddc 	.word	0x00001ddc
  333dd8:	00001234 	.word	0x00001234
