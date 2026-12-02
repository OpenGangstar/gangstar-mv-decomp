/* _ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev
 * AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>::~AnimatorTreeNodeBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62358
 * Address: 0x00333c75  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62358
 * Status: analysis listing
 */

00333c74 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev>:
  333c74:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  333c76:	4d16      	ldr	r5, [pc, #88]	(333cd0 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev+0x5c>)
  333c78:	4b16      	ldr	r3, [pc, #88]	(333cd4 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev+0x60>)
  333c7a:	4f17      	ldr	r7, [pc, #92]	(333cd8 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev+0x64>)
  333c7c:	447d      	add	r5, pc
  333c7e:	58eb      	ldr	r3, [r5, r3]
  333c80:	59ef      	ldr	r7, [r5, r7]
  333c82:	1c04      	adds	r4, r0, #0
  333c84:	3308      	adds	r3, #8
  333c86:	6003      	str	r3, [r0, #0]
  333c88:	6943      	ldr	r3, [r0, #20]
  333c8a:	3708      	adds	r7, #8
  333c8c:	6107      	str	r7, [r0, #16]
  333c8e:	681a      	ldr	r2, [r3, #0]
  333c90:	4e12      	ldr	r6, [pc, #72]	(333cdc <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev+0x68>)
  333c92:	3a0c      	subs	r2, #12
  333c94:	6810      	ldr	r0, [r2, #0]
  333c96:	1818      	adds	r0, r3, r0
  333c98:	f74e fa28 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333c9c:	59ae      	ldr	r6, [r5, r6]
  333c9e:	68e3      	ldr	r3, [r4, #12]
  333ca0:	60a7      	str	r7, [r4, #8]
  333ca2:	3608      	adds	r6, #8
  333ca4:	6126      	str	r6, [r4, #16]
  333ca6:	681a      	ldr	r2, [r3, #0]
  333ca8:	3a0c      	subs	r2, #12
  333caa:	6810      	ldr	r0, [r2, #0]
  333cac:	1818      	adds	r0, r3, r0
  333cae:	f74e fa1d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333cb2:	4b0b      	ldr	r3, [pc, #44]	(333ce0 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev+0x6c>)
  333cb4:	60a6      	str	r6, [r4, #8]
  333cb6:	58eb      	ldr	r3, [r5, r3]
  333cb8:	3308      	adds	r3, #8
  333cba:	6023      	str	r3, [r4, #0]
  333cbc:	6863      	ldr	r3, [r4, #4]
  333cbe:	681a      	ldr	r2, [r3, #0]
  333cc0:	3a0c      	subs	r2, #12
  333cc2:	6810      	ldr	r0, [r2, #0]
  333cc4:	1818      	adds	r0, r3, r0
  333cc6:	f74e fa11 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333cca:	6026      	str	r6, [r4, #0]
  333ccc:	1c20      	adds	r0, r4, #0
  333cce:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  333cd0:	0033ff08 	.word	0x0033ff08
  333cd4:	00001cac 	.word	0x00001cac
  333cd8:	00001ddc 	.word	0x00001ddc
  333cdc:	0000305c 	.word	0x0000305c
  333ce0:	00001234 	.word	0x00001234
