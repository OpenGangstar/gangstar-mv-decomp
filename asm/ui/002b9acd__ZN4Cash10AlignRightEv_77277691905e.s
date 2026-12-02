/* _ZN4Cash10AlignRightEv
 * Cash::AlignRight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58766
 * Address: 0x002b9acd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: Cash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58766
 * Status: analysis listing
 */

002b9acc <_ZN4Cash10AlignRightEv>:
  2b9acc:	b510      	push	{r4, lr}
  2b9ace:	2374      	movs	r3, #116
  2b9ad0:	2200      	movs	r2, #0
  2b9ad2:	b082      	sub	sp, #8
  2b9ad4:	54c2      	strb	r2, [r0, r3]
  2b9ad6:	1c04      	adds	r4, r0, #0
  2b9ad8:	f7c8 fc96 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b9adc:	a901      	add	r1, sp, #4
  2b9ade:	466a      	mov	r2, sp
  2b9ae0:	f7c9 fdf4 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  2b9ae4:	6ee3      	ldr	r3, [r4, #108]
  2b9ae6:	9a01      	ldr	r2, [sp, #4]
  2b9ae8:	b002      	add	sp, #8
  2b9aea:	1ad3      	subs	r3, r2, r3
  2b9aec:	66e3      	str	r3, [r4, #108]
  2b9aee:	bd10      	pop	{r4, pc}
