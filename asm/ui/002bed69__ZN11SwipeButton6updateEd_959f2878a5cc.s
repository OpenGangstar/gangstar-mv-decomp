/* _ZN11SwipeButton6updateEd
 * SwipeButton::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61469
 * Address: 0x002bed69  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: SwipeButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61469
 * Status: analysis listing
 */

002bed68 <_ZN11SwipeButton6updateEd>:
  2bed68:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bed6a:	4647      	mov	r7, r8
  2bed6c:	b480      	push	{r7}
  2bed6e:	b086      	sub	sp, #24
  2bed70:	1c04      	adds	r4, r0, #0
  2bed72:	f7c3 fb49 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bed76:	2300      	movs	r3, #0
  2bed78:	a905      	add	r1, sp, #20
  2bed7a:	aa04      	add	r2, sp, #16
  2bed7c:	9305      	str	r3, [sp, #20]
  2bed7e:	9304      	str	r3, [sp, #16]
  2bed80:	4d18      	ldr	r5, [pc, #96]	(2bede4 <_ZN11SwipeButton6updateEd+0x7c>)
  2bed82:	f7c4 fcb1 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  2bed86:	68e3      	ldr	r3, [r4, #12]
  2bed88:	447d      	add	r5, pc
  2bed8a:	07da      	lsls	r2, r3, #31
  2bed8c:	d526      	bpl.n	2beddc <_ZN11SwipeButton6updateEd+0x74>
  2bed8e:	4b16      	ldr	r3, [pc, #88]	(2bede8 <_ZN11SwipeButton6updateEd+0x80>)
  2bed90:	9f05      	ldr	r7, [sp, #20]
  2bed92:	6921      	ldr	r1, [r4, #16]
  2bed94:	58eb      	ldr	r3, [r5, r3]
  2bed96:	1c38      	adds	r0, r7, #0
  2bed98:	466d      	mov	r5, sp
  2bed9a:	681e      	ldr	r6, [r3, #0]
  2bed9c:	f7c0 e9f6 	blx	27f18c <_stack+0x1ff18c>
  2beda0:	9b04      	ldr	r3, [sp, #16]
  2beda2:	6961      	ldr	r1, [r4, #20]
  2beda4:	9000      	str	r0, [sp, #0]
  2beda6:	1c18      	adds	r0, r3, #0
  2beda8:	4698      	mov	r8, r3
  2bedaa:	f7c0 e9f0 	blx	27f18c <_stack+0x1ff18c>
  2bedae:	69a1      	ldr	r1, [r4, #24]
  2bedb0:	6068      	str	r0, [r5, #4]
  2bedb2:	1c38      	adds	r0, r7, #0
  2bedb4:	f7c0 e9ea 	blx	27f18c <_stack+0x1ff18c>
  2bedb8:	69e1      	ldr	r1, [r4, #28]
  2bedba:	60a8      	str	r0, [r5, #8]
  2bedbc:	4640      	mov	r0, r8
  2bedbe:	f7c0 e9e6 	blx	27f18c <_stack+0x1ff18c>
  2bedc2:	60e8      	str	r0, [r5, #12]
  2bedc4:	6833      	ldr	r3, [r6, #0]
  2bedc6:	4669      	mov	r1, sp
  2bedc8:	1c30      	adds	r0, r6, #0
  2bedca:	6b9b      	ldr	r3, [r3, #56]
  2bedcc:	4798      	blx	r3
  2bedce:	1c01      	adds	r1, r0, #0
  2bedd0:	1c42      	adds	r2, r0, #1
  2bedd2:	d003      	beq.n	2beddc <_ZN11SwipeButton6updateEd+0x74>
  2bedd4:	6823      	ldr	r3, [r4, #0]
  2bedd6:	1c20      	adds	r0, r4, #0
  2bedd8:	6a9b      	ldr	r3, [r3, #40]
  2bedda:	4798      	blx	r3
  2beddc:	b006      	add	sp, #24
  2bedde:	bc04      	pop	{r2}
  2bede0:	4690      	mov	r8, r2
  2bede2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bede4:	003b4dfc 	.word	0x003b4dfc
  2bede8:	00000554 	.word	0x00000554
