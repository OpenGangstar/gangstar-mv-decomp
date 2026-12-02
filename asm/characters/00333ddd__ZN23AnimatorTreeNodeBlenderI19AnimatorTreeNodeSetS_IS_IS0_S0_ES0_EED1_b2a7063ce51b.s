/* _ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EED1Ev
 * AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeSet> >::~AnimatorTreeNodeBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55921
 * Address: 0x00333ddd  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55921
 * Status: analysis listing
 */

00333ddc <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EED1Ev>:
  333ddc:	b570      	push	{r4, r5, r6, lr}
  333dde:	4d13      	ldr	r5, [pc, #76]	(333e2c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EED1Ev+0x50>)
  333de0:	4b13      	ldr	r3, [pc, #76]	(333e30 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EED1Ev+0x54>)
  333de2:	1c04      	adds	r4, r0, #0
  333de4:	447d      	add	r5, pc
  333de6:	58eb      	ldr	r3, [r5, r3]
  333de8:	4e12      	ldr	r6, [pc, #72]	(333e34 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EED1Ev+0x58>)
  333dea:	3308      	adds	r3, #8
  333dec:	6003      	str	r3, [r0, #0]
  333dee:	3010      	adds	r0, #16
  333df0:	f7ff ffc0 	bl	333d74 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev>
  333df4:	4b10      	ldr	r3, [pc, #64]	(333e38 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EED1Ev+0x5c>)
  333df6:	58eb      	ldr	r3, [r5, r3]
  333df8:	3308      	adds	r3, #8
  333dfa:	60a3      	str	r3, [r4, #8]
  333dfc:	68e3      	ldr	r3, [r4, #12]
  333dfe:	681a      	ldr	r2, [r3, #0]
  333e00:	3a0c      	subs	r2, #12
  333e02:	6810      	ldr	r0, [r2, #0]
  333e04:	1818      	adds	r0, r3, r0
  333e06:	f74e f971 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333e0a:	4b0c      	ldr	r3, [pc, #48]	(333e3c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EED1Ev+0x60>)
  333e0c:	59ae      	ldr	r6, [r5, r6]
  333e0e:	58eb      	ldr	r3, [r5, r3]
  333e10:	3608      	adds	r6, #8
  333e12:	60a6      	str	r6, [r4, #8]
  333e14:	3308      	adds	r3, #8
  333e16:	6023      	str	r3, [r4, #0]
  333e18:	6863      	ldr	r3, [r4, #4]
  333e1a:	681a      	ldr	r2, [r3, #0]
  333e1c:	3a0c      	subs	r2, #12
  333e1e:	6810      	ldr	r0, [r2, #0]
  333e20:	1818      	adds	r0, r3, r0
  333e22:	f74e f963 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333e26:	6026      	str	r6, [r4, #0]
  333e28:	1c20      	adds	r0, r4, #0
  333e2a:	bd70      	pop	{r4, r5, r6, pc}
  333e2c:	0033fda0 	.word	0x0033fda0
  333e30:	00002f44 	.word	0x00002f44
  333e34:	0000305c 	.word	0x0000305c
  333e38:	00001ddc 	.word	0x00001ddc
  333e3c:	00001234 	.word	0x00001234
