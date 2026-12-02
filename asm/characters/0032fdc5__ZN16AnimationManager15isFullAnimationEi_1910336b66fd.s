/* _ZN16AnimationManager15isFullAnimationEi
 * AnimationManager::isFullAnimation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50823
 * Address: 0x0032fdc5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50823
 * Status: analysis listing
 */

0032fdc4 <_ZN16AnimationManager15isFullAnimationEi>:
  32fdc4:	b510      	push	{r4, lr}
  32fdc6:	1c04      	adds	r4, r0, #0
  32fdc8:	2000      	movs	r0, #0
  32fdca:	2c00      	cmp	r4, #0
  32fdcc:	db09      	blt.n	32fde2 <_ZN16AnimationManager15isFullAnimationEi+0x1e>
  32fdce:	1c20      	adds	r0, r4, #0
  32fdd0:	f7ff ffc2 	bl	32fd58 <_ZN16AnimationManager22getAnimationDescriptorEi>
  32fdd4:	6983      	ldr	r3, [r0, #24]
  32fdd6:	2001      	movs	r0, #1
  32fdd8:	2b01      	cmp	r3, #1
  32fdda:	d002      	beq.n	32fde2 <_ZN16AnimationManager15isFullAnimationEi+0x1e>
  32fddc:	1c20      	adds	r0, r4, #0
  32fdde:	f7ff ffc9 	bl	32fd74 <_ZN16AnimationManager17isBlend2AnimationEi>
  32fde2:	bd10      	pop	{r4, pc}
