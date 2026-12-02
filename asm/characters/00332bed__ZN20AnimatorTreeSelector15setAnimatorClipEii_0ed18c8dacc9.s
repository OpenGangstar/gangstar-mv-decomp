/* _ZN20AnimatorTreeSelector15setAnimatorClipEii
 * AnimatorTreeSelector::setAnimatorClip(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60809
 * Address: 0x00332bed  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60809
 * Status: analysis listing
 */

00332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>:
  332bec:	b510      	push	{r4, lr}
  332bee:	3108      	adds	r1, #8
  332bf0:	0089      	lsls	r1, r1, #2
  332bf2:	5808      	ldr	r0, [r1, r0]
  332bf4:	1c14      	adds	r4, r2, #0
  332bf6:	2800      	cmp	r0, #0
  332bf8:	d006      	beq.n	332c08 <_ZN20AnimatorTreeSelector15setAnimatorClipEii+0x1c>
  332bfa:	6803      	ldr	r3, [r0, #0]
  332bfc:	6c5b      	ldr	r3, [r3, #68]
  332bfe:	4798      	blx	r3
  332c00:	6803      	ldr	r3, [r0, #0]
  332c02:	1c21      	adds	r1, r4, #0
  332c04:	691b      	ldr	r3, [r3, #16]
  332c06:	4798      	blx	r3
  332c08:	bd10      	pop	{r4, pc}
