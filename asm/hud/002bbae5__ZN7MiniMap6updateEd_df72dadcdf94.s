/* _ZN7MiniMap6updateEd
 * MiniMap::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54737
 * Address: 0x002bbae5  Size: 0xcc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54737
 * Status: analysis listing
 */

002bbae4 <_ZN7MiniMap6updateEd>:
  2bbae4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2bbae6:	465f      	mov	r7, fp
  2bbae8:	4656      	mov	r6, sl
  2bbaea:	464d      	mov	r5, r9
  2bbaec:	4644      	mov	r4, r8
  2bbaee:	b4f0      	push	{r4, r5, r6, r7}
  2bbaf0:	1c05      	adds	r5, r0, #0
  2bbaf2:	6e40      	ldr	r0, [r0, #100]
  2bbaf4:	1c16      	adds	r6, r2, #0
  2bbaf6:	1c1f      	adds	r7, r3, #0
  2bbaf8:	2800      	cmp	r0, #0
  2bbafa:	d002      	beq.n	2bbb02 <_ZN7MiniMap6updateEd+0x1e>
  2bbafc:	68eb      	ldr	r3, [r5, #12]
  2bbafe:	07da      	lsls	r2, r3, #31
  2bbb00:	d405      	bmi.n	2bbb0e <_ZN7MiniMap6updateEd+0x2a>
  2bbb02:	bc3c      	pop	{r2, r3, r4, r5}
  2bbb04:	4690      	mov	r8, r2
  2bbb06:	4699      	mov	r9, r3
  2bbb08:	46a2      	mov	sl, r4
  2bbb0a:	46ab      	mov	fp, r5
  2bbb0c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2bbb0e:	6803      	ldr	r3, [r0, #0]
  2bbb10:	228c      	movs	r2, #140
  2bbb12:	4690      	mov	r8, r2
  2bbb14:	589b      	ldr	r3, [r3, r2]
  2bbb16:	4798      	blx	r3
  2bbb18:	2380      	movs	r3, #128
  2bbb1a:	58eb      	ldr	r3, [r5, r3]
  2bbb1c:	1c04      	adds	r4, r0, #0
  2bbb1e:	1c19      	adds	r1, r3, #0
  2bbb20:	469a      	mov	sl, r3
  2bbb22:	f7c3 e954 	blx	27edcc <_stack+0x1fedcc>
  2bbb26:	2800      	cmp	r0, #0
  2bbb28:	d13a      	bne.n	2bbba0 <_ZN7MiniMap6updateEd+0xbc>
  2bbb2a:	2384      	movs	r3, #132
  2bbb2c:	58eb      	ldr	r3, [r5, r3]
  2bbb2e:	1c20      	adds	r0, r4, #0
  2bbb30:	1c19      	adds	r1, r3, #0
  2bbb32:	4699      	mov	r9, r3
  2bbb34:	f7c3 e854 	blx	27ebe0 <_stack+0x1febe0>
  2bbb38:	2800      	cmp	r0, #0
  2bbb3a:	d035      	beq.n	2bbba8 <_ZN7MiniMap6updateEd+0xc4>
  2bbb3c:	2388      	movs	r3, #136
  2bbb3e:	58eb      	ldr	r3, [r5, r3]
  2bbb40:	469b      	mov	fp, r3
  2bbb42:	4643      	mov	r3, r8
  2bbb44:	58e8      	ldr	r0, [r5, r3]
  2bbb46:	4659      	mov	r1, fp
  2bbb48:	f7c2 eeac 	blx	27e8a4 <_stack+0x1fe8a4>
  2bbb4c:	4651      	mov	r1, sl
  2bbb4e:	4680      	mov	r8, r0
  2bbb50:	1c20      	adds	r0, r4, #0
  2bbb52:	f7c2 eea8 	blx	27e8a4 <_stack+0x1fe8a4>
  2bbb56:	4651      	mov	r1, sl
  2bbb58:	1c04      	adds	r4, r0, #0
  2bbb5a:	4648      	mov	r0, r9
  2bbb5c:	f7c2 eea2 	blx	27e8a4 <_stack+0x1fe8a4>
  2bbb60:	1c01      	adds	r1, r0, #0
  2bbb62:	1c20      	adds	r0, r4, #0
  2bbb64:	f7c3 eaa6 	blx	27f0b4 <_stack+0x1ff0b4>
  2bbb68:	1c01      	adds	r1, r0, #0
  2bbb6a:	4640      	mov	r0, r8
  2bbb6c:	f7c3 eb0e 	blx	27f18c <_stack+0x1ff18c>
  2bbb70:	1c01      	adds	r1, r0, #0
  2bbb72:	4658      	mov	r0, fp
  2bbb74:	f7c3 ea32 	blx	27efdc <_stack+0x1fefdc>
  2bbb78:	66e8      	str	r0, [r5, #108]
  2bbb7a:	6dec      	ldr	r4, [r5, #92]
  2bbb7c:	355c      	adds	r5, #92
  2bbb7e:	42a5      	cmp	r5, r4
  2bbb80:	d0bf      	beq.n	2bbb02 <_ZN7MiniMap6updateEd+0x1e>
  2bbb82:	7c23      	ldrb	r3, [r4, #16]
  2bbb84:	2b00      	cmp	r3, #0
  2bbb86:	d101      	bne.n	2bbb8c <_ZN7MiniMap6updateEd+0xa8>
  2bbb88:	6824      	ldr	r4, [r4, #0]
  2bbb8a:	e7f8      	b.n	2bbb7e <_ZN7MiniMap6updateEd+0x9a>
  2bbb8c:	1c39      	adds	r1, r7, #0
  2bbb8e:	1c30      	adds	r0, r6, #0
  2bbb90:	f7c3 e808 	blx	27eba4 <_stack+0x1feba4>
  2bbb94:	1c01      	adds	r1, r0, #0
  2bbb96:	68e0      	ldr	r0, [r4, #12]
  2bbb98:	f0a7 fb80 	bl	36329c <_ZN10AnimObject11UpdateFrameEf>
  2bbb9c:	6824      	ldr	r4, [r4, #0]
  2bbb9e:	e7ee      	b.n	2bbb7e <_ZN7MiniMap6updateEd+0x9a>
  2bbba0:	2388      	movs	r3, #136
  2bbba2:	58eb      	ldr	r3, [r5, r3]
  2bbba4:	66eb      	str	r3, [r5, #108]
  2bbba6:	e7e8      	b.n	2bbb7a <_ZN7MiniMap6updateEd+0x96>
  2bbba8:	4642      	mov	r2, r8
  2bbbaa:	58ab      	ldr	r3, [r5, r2]
  2bbbac:	66eb      	str	r3, [r5, #108]
  2bbbae:	e7e4      	b.n	2bbb7a <_ZN7MiniMap6updateEd+0x96>
