/* _ZN16AnimationManager17isBlend9AnimationEi
 * AnimationManager::isBlend9Animation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59047
 * Address: 0x0032fd8d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59047
 * Status: analysis listing
 */

0032fd8c <_ZN16AnimationManager17isBlend9AnimationEi>:
  32fd8c:	b510      	push	{r4, lr}
  32fd8e:	2300      	movs	r3, #0
  32fd90:	2800      	cmp	r0, #0
  32fd92:	db05      	blt.n	32fda0 <_ZN16AnimationManager17isBlend9AnimationEi+0x14>
  32fd94:	f7ff ffe0 	bl	32fd58 <_ZN16AnimationManager22getAnimationDescriptorEi>
  32fd98:	6983      	ldr	r3, [r0, #24]
  32fd9a:	3b05      	subs	r3, #5
  32fd9c:	425a      	negs	r2, r3
  32fd9e:	4153      	adcs	r3, r2
  32fda0:	1c18      	adds	r0, r3, #0
  32fda2:	bd10      	pop	{r4, pc}
