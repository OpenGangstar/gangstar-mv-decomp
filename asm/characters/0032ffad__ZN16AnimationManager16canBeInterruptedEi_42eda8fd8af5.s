/* _ZN16AnimationManager16canBeInterruptedEi
 * AnimationManager::canBeInterrupted(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69844
 * Address: 0x0032ffad  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69844
 * Status: analysis listing
 */

0032ffac <_ZN16AnimationManager16canBeInterruptedEi>:
  32ffac:	2894      	cmp	r0, #148
  32ffae:	dc03      	bgt.n	32ffb8 <_ZN16AnimationManager16canBeInterruptedEi+0xc>
  32ffb0:	2891      	cmp	r0, #145
  32ffb2:	db06      	blt.n	32ffc2 <_ZN16AnimationManager16canBeInterruptedEi+0x16>
  32ffb4:	2000      	movs	r0, #0
  32ffb6:	e003      	b.n	32ffc0 <_ZN16AnimationManager16canBeInterruptedEi+0x14>
  32ffb8:	3897      	subs	r0, #151
  32ffba:	2801      	cmp	r0, #1
  32ffbc:	d9fa      	bls.n	32ffb4 <_ZN16AnimationManager16canBeInterruptedEi+0x8>
  32ffbe:	2001      	movs	r0, #1
  32ffc0:	4770      	bx	lr
  32ffc2:	381a      	subs	r0, #26
  32ffc4:	2804      	cmp	r0, #4
  32ffc6:	d8fa      	bhi.n	32ffbe <_ZN16AnimationManager16canBeInterruptedEi+0x12>
  32ffc8:	2000      	movs	r0, #0
  32ffca:	e7f9      	b.n	32ffc0 <_ZN16AnimationManager16canBeInterruptedEi+0x14>
