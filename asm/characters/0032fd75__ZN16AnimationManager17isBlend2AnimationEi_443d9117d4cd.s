/* _ZN16AnimationManager17isBlend2AnimationEi
 * AnimationManager::isBlend2Animation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55590
 * Address: 0x0032fd75  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55590
 * Status: analysis listing
 */

0032fd74 <_ZN16AnimationManager17isBlend2AnimationEi>:
  32fd74:	b510      	push	{r4, lr}
  32fd76:	2300      	movs	r3, #0
  32fd78:	2800      	cmp	r0, #0
  32fd7a:	db05      	blt.n	32fd88 <_ZN16AnimationManager17isBlend2AnimationEi+0x14>
  32fd7c:	f7ff ffec 	bl	32fd58 <_ZN16AnimationManager22getAnimationDescriptorEi>
  32fd80:	6983      	ldr	r3, [r0, #24]
  32fd82:	3b04      	subs	r3, #4
  32fd84:	425a      	negs	r2, r3
  32fd86:	4153      	adcs	r3, r2
  32fd88:	1c18      	adds	r0, r3, #0
  32fd8a:	bd10      	pop	{r4, pc}
