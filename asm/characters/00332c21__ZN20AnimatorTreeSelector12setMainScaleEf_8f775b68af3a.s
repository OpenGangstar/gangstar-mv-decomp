/* _ZN20AnimatorTreeSelector12setMainScaleEf
 * AnimatorTreeSelector::setMainScale(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61657
 * Address: 0x00332c21  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61657
 * Status: analysis listing
 */

00332c20 <_ZN20AnimatorTreeSelector12setMainScaleEf>:
  332c20:	b510      	push	{r4, lr}
  332c22:	6a00      	ldr	r0, [r0, #32]
  332c24:	1c0c      	adds	r4, r1, #0
  332c26:	2800      	cmp	r0, #0
  332c28:	d006      	beq.n	332c38 <_ZN20AnimatorTreeSelector12setMainScaleEf+0x18>
  332c2a:	6803      	ldr	r3, [r0, #0]
  332c2c:	6c5b      	ldr	r3, [r3, #68]
  332c2e:	4798      	blx	r3
  332c30:	6803      	ldr	r3, [r0, #0]
  332c32:	1c21      	adds	r1, r4, #0
  332c34:	6c9b      	ldr	r3, [r3, #72]
  332c36:	4798      	blx	r3
  332c38:	bd10      	pop	{r4, pc}
