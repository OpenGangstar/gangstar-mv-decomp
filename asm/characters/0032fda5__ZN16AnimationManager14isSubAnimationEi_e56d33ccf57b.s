/* _ZN16AnimationManager14isSubAnimationEi
 * AnimationManager::isSubAnimation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51536
 * Address: 0x0032fda5  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51536
 * Status: analysis listing
 */

0032fda4 <_ZN16AnimationManager14isSubAnimationEi>:
  32fda4:	b510      	push	{r4, lr}
  32fda6:	1e04      	subs	r4, r0, #0
  32fda8:	db09      	blt.n	32fdbe <_ZN16AnimationManager14isSubAnimationEi+0x1a>
  32fdaa:	1c20      	adds	r0, r4, #0
  32fdac:	f7ff ffd4 	bl	32fd58 <_ZN16AnimationManager22getAnimationDescriptorEi>
  32fdb0:	6983      	ldr	r3, [r0, #24]
  32fdb2:	2b03      	cmp	r3, #3
  32fdb4:	d003      	beq.n	32fdbe <_ZN16AnimationManager14isSubAnimationEi+0x1a>
  32fdb6:	1c20      	adds	r0, r4, #0
  32fdb8:	f7ff ffe8 	bl	32fd8c <_ZN16AnimationManager17isBlend9AnimationEi>
  32fdbc:	e000      	b.n	32fdc0 <_ZN16AnimationManager14isSubAnimationEi+0x1c>
  32fdbe:	2001      	movs	r0, #1
  32fdc0:	bd10      	pop	{r4, pc}
