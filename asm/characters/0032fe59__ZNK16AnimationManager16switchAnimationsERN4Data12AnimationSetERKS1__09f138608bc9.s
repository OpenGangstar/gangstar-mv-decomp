/* _ZNK16AnimationManager16switchAnimationsERN4Data12AnimationSetERKS1_
 * AnimationManager::switchAnimations(Data::AnimationSet&, Data::AnimationSet const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61352
 * Address: 0x0032fe59  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61352
 * Status: analysis listing
 */

0032fe58 <_ZNK16AnimationManager16switchAnimationsERN4Data12AnimationSetERKS1_>:
  32fe58:	b5f0      	push	{r4, r5, r6, r7, lr}
  32fe5a:	4647      	mov	r7, r8
  32fe5c:	b480      	push	{r7}
  32fe5e:	4688      	mov	r8, r1
  32fe60:	1c11      	adds	r1, r2, #0
  32fe62:	1c05      	adds	r5, r0, #0
  32fe64:	1c16      	adds	r6, r2, #0
  32fe66:	f7ff ffe1 	bl	32fe2c <_ZNK16AnimationManager20getAnimationsSetSizeERKN4Data12AnimationSetE>
  32fe6a:	1e07      	subs	r7, r0, #0
  32fe6c:	dd10      	ble.n	32fe90 <_ZNK16AnimationManager16switchAnimationsERN4Data12AnimationSetERKS1_+0x38>
  32fe6e:	2400      	movs	r4, #0
  32fe70:	1c28      	adds	r0, r5, #0
  32fe72:	1c31      	adds	r1, r6, #0
  32fe74:	1c22      	adds	r2, r4, #0
  32fe76:	f7ff ffc3 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  32fe7a:	1c03      	adds	r3, r0, #0
  32fe7c:	1cc2      	adds	r2, r0, #3
  32fe7e:	d004      	beq.n	32fe8a <_ZNK16AnimationManager16switchAnimationsERN4Data12AnimationSetERKS1_+0x32>
  32fe80:	1c28      	adds	r0, r5, #0
  32fe82:	4641      	mov	r1, r8
  32fe84:	1c22      	adds	r2, r4, #0
  32fe86:	f7ff ffd3 	bl	32fe30 <_ZNK16AnimationManager12setAnimationERN4Data12AnimationSetEii>
  32fe8a:	3401      	adds	r4, #1
  32fe8c:	42a7      	cmp	r7, r4
  32fe8e:	dcef      	bgt.n	32fe70 <_ZNK16AnimationManager16switchAnimationsERN4Data12AnimationSetERKS1_+0x18>
  32fe90:	bc04      	pop	{r2}
  32fe92:	4690      	mov	r8, r2
  32fe94:	bdf0      	pop	{r4, r5, r6, r7, pc}
