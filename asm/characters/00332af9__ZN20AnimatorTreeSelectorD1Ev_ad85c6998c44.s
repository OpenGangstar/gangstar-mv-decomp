/* _ZN20AnimatorTreeSelectorD1Ev
 * AnimatorTreeSelector::~AnimatorTreeSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51816
 * Address: 0x00332af9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51816
 * Status: analysis listing
 */

00332af8 <_ZN20AnimatorTreeSelectorD1Ev>:
  332af8:	b570      	push	{r4, r5, r6, lr}
  332afa:	4b0a      	ldr	r3, [pc, #40]	(332b24 <_ZN20AnimatorTreeSelectorD1Ev+0x2c>)
  332afc:	4a0a      	ldr	r2, [pc, #40]	(332b28 <_ZN20AnimatorTreeSelectorD1Ev+0x30>)
  332afe:	1c05      	adds	r5, r0, #0
  332b00:	447b      	add	r3, pc
  332b02:	589a      	ldr	r2, [r3, r2]
  332b04:	2400      	movs	r4, #0
  332b06:	3208      	adds	r2, #8
  332b08:	6002      	str	r2, [r0, #0]
  332b0a:	192b      	adds	r3, r5, r4
  332b0c:	6858      	ldr	r0, [r3, #4]
  332b0e:	2800      	cmp	r0, #0
  332b10:	d002      	beq.n	332b18 <_ZN20AnimatorTreeSelectorD1Ev+0x20>
  332b12:	6803      	ldr	r3, [r0, #0]
  332b14:	685b      	ldr	r3, [r3, #4]
  332b16:	4798      	blx	r3
  332b18:	3404      	adds	r4, #4
  332b1a:	2c18      	cmp	r4, #24
  332b1c:	d1f5      	bne.n	332b0a <_ZN20AnimatorTreeSelectorD1Ev+0x12>
  332b1e:	1c28      	adds	r0, r5, #0
  332b20:	bd70      	pop	{r4, r5, r6, pc}
  332b22:	46c0      	nop			(mov r8, r8)
  332b24:	00341084 	.word	0x00341084
  332b28:	0000126c 	.word	0x0000126c
