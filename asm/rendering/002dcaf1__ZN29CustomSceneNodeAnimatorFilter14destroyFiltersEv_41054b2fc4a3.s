/* _ZN29CustomSceneNodeAnimatorFilter14destroyFiltersEv
 * CustomSceneNodeAnimatorFilter::destroyFilters()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51797
 * Address: 0x002dcaf1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorFilter
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51797
 * Status: analysis listing
 */

002dcaf0 <_ZN29CustomSceneNodeAnimatorFilter14destroyFiltersEv>:
  2dcaf0:	b510      	push	{r4, lr}
  2dcaf2:	4b08      	ldr	r3, [pc, #32]	(2dcb14 <_ZN29CustomSceneNodeAnimatorFilter14destroyFiltersEv+0x24>)
  2dcaf4:	4908      	ldr	r1, [pc, #32]	(2dcb18 <_ZN29CustomSceneNodeAnimatorFilter14destroyFiltersEv+0x28>)
  2dcaf6:	447b      	add	r3, pc
  2dcaf8:	585a      	ldr	r2, [r3, r1]
  2dcafa:	6810      	ldr	r0, [r2, #0]
  2dcafc:	6854      	ldr	r4, [r2, #4]
  2dcafe:	42a0      	cmp	r0, r4
  2dcb00:	d000      	beq.n	2dcb04 <_ZN29CustomSceneNodeAnimatorFilter14destroyFiltersEv+0x14>
  2dcb02:	6050      	str	r0, [r2, #4]
  2dcb04:	585b      	ldr	r3, [r3, r1]
  2dcb06:	68da      	ldr	r2, [r3, #12]
  2dcb08:	6919      	ldr	r1, [r3, #16]
  2dcb0a:	428a      	cmp	r2, r1
  2dcb0c:	d000      	beq.n	2dcb10 <_ZN29CustomSceneNodeAnimatorFilter14destroyFiltersEv+0x20>
  2dcb0e:	611a      	str	r2, [r3, #16]
  2dcb10:	bd10      	pop	{r4, pc}
  2dcb12:	46c0      	nop			(mov r8, r8)
  2dcb14:	0039708e 	.word	0x0039708e
  2dcb18:	00001ca4 	.word	0x00001ca4
