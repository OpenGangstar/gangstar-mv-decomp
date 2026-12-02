/* _ZN20AnimatorTreeSelector11setSubScaleEf
 * AnimatorTreeSelector::setSubScale(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58890
 * Address: 0x00332c3d  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58890
 * Status: analysis listing
 */

00332c3c <_ZN20AnimatorTreeSelector11setSubScaleEf>:
  332c3c:	b510      	push	{r4, lr}
  332c3e:	6a40      	ldr	r0, [r0, #36]
  332c40:	1c0c      	adds	r4, r1, #0
  332c42:	2800      	cmp	r0, #0
  332c44:	d006      	beq.n	332c54 <_ZN20AnimatorTreeSelector11setSubScaleEf+0x18>
  332c46:	6803      	ldr	r3, [r0, #0]
  332c48:	6c5b      	ldr	r3, [r3, #68]
  332c4a:	4798      	blx	r3
  332c4c:	6803      	ldr	r3, [r0, #0]
  332c4e:	1c21      	adds	r1, r4, #0
  332c50:	6c9b      	ldr	r3, [r3, #72]
  332c52:	4798      	blx	r3
  332c54:	bd10      	pop	{r4, pc}
