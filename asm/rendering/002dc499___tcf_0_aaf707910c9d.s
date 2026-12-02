/* __tcf_0
 * __tcf_0
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5612
 * Address: 0x002dc499  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:CustomSceneNodeAnimator.cpp
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: (5584, 'CustomSceneNodeAnimator.cpp')
 * Alias local source evidence: [(5584, 'CustomSceneNodeAnimator.cpp')]
 * Alias symbol indices: 5612
 * Status: analysis listing
 */

002dc498 <__tcf_0>:
  2dc498:	b570      	push	{r4, r5, r6, lr}
  2dc49a:	4c09      	ldr	r4, [pc, #36]	(2dc4c0 <__tcf_0+0x28>)
  2dc49c:	4d09      	ldr	r5, [pc, #36]	(2dc4c4 <__tcf_0+0x2c>)
  2dc49e:	447c      	add	r4, pc
  2dc4a0:	5963      	ldr	r3, [r4, r5]
  2dc4a2:	68d8      	ldr	r0, [r3, #12]
  2dc4a4:	2800      	cmp	r0, #0
  2dc4a6:	d002      	beq.n	2dc4ae <__tcf_0+0x16>
  2dc4a8:	2100      	movs	r1, #0
  2dc4aa:	f7a4 ff85 	bl	2813b8 <_Z10CustomFreePvi>
  2dc4ae:	5963      	ldr	r3, [r4, r5]
  2dc4b0:	6818      	ldr	r0, [r3, #0]
  2dc4b2:	2800      	cmp	r0, #0
  2dc4b4:	d002      	beq.n	2dc4bc <__tcf_0+0x24>
  2dc4b6:	2100      	movs	r1, #0
  2dc4b8:	f7a4 ff7e 	bl	2813b8 <_Z10CustomFreePvi>
  2dc4bc:	bd70      	pop	{r4, r5, r6, pc}
  2dc4be:	46c0      	nop			(mov r8, r8)
  2dc4c0:	003976e6 	.word	0x003976e6
  2dc4c4:	00001ca4 	.word	0x00001ca4
