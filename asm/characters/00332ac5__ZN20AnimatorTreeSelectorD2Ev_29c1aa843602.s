/* _ZN20AnimatorTreeSelectorD2Ev
 * AnimatorTreeSelector::~AnimatorTreeSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65979
 * Address: 0x00332ac5  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65979
 * Status: analysis listing
 */

00332ac4 <_ZN20AnimatorTreeSelectorD2Ev>:
  332ac4:	b570      	push	{r4, r5, r6, lr}
  332ac6:	4b0a      	ldr	r3, [pc, #40]	(332af0 <_ZN20AnimatorTreeSelectorD2Ev+0x2c>)
  332ac8:	4a0a      	ldr	r2, [pc, #40]	(332af4 <_ZN20AnimatorTreeSelectorD2Ev+0x30>)
  332aca:	1c05      	adds	r5, r0, #0
  332acc:	447b      	add	r3, pc
  332ace:	589a      	ldr	r2, [r3, r2]
  332ad0:	2400      	movs	r4, #0
  332ad2:	3208      	adds	r2, #8
  332ad4:	6002      	str	r2, [r0, #0]
  332ad6:	192b      	adds	r3, r5, r4
  332ad8:	6858      	ldr	r0, [r3, #4]
  332ada:	2800      	cmp	r0, #0
  332adc:	d002      	beq.n	332ae4 <_ZN20AnimatorTreeSelectorD2Ev+0x20>
  332ade:	6803      	ldr	r3, [r0, #0]
  332ae0:	685b      	ldr	r3, [r3, #4]
  332ae2:	4798      	blx	r3
  332ae4:	3404      	adds	r4, #4
  332ae6:	2c18      	cmp	r4, #24
  332ae8:	d1f5      	bne.n	332ad6 <_ZN20AnimatorTreeSelectorD2Ev+0x12>
  332aea:	1c28      	adds	r0, r5, #0
  332aec:	bd70      	pop	{r4, r5, r6, pc}
  332aee:	46c0      	nop			(mov r8, r8)
  332af0:	003410b8 	.word	0x003410b8
  332af4:	0000126c 	.word	0x0000126c
