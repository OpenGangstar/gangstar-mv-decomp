/* _ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i
 * AnimationManager::switchAnimation(Data::AnimationSet&, int, Data::AnimationSet const&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59780
 * Address: 0x0032fe39  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59780
 * Status: analysis listing
 */

0032fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>:
  32fe38:	b570      	push	{r4, r5, r6, lr}
  32fe3a:	1c0e      	adds	r6, r1, #0
  32fe3c:	1c15      	adds	r5, r2, #0
  32fe3e:	1c19      	adds	r1, r3, #0
  32fe40:	9a04      	ldr	r2, [sp, #16]
  32fe42:	1c04      	adds	r4, r0, #0
  32fe44:	f7ff ffdc 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  32fe48:	1c31      	adds	r1, r6, #0
  32fe4a:	1c03      	adds	r3, r0, #0
  32fe4c:	1c2a      	adds	r2, r5, #0
  32fe4e:	1c20      	adds	r0, r4, #0
  32fe50:	f7ff ffee 	bl	32fe30 <_ZNK16AnimationManager12setAnimationERN4Data12AnimationSetEii>
  32fe54:	bd70      	pop	{r4, r5, r6, pc}
