/* _ZN20AnimatorTreeSelectorC2Ev
 * AnimatorTreeSelector::AnimatorTreeSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51387
 * Address: 0x00332bad  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51387
 * Status: analysis listing
 */

00332bac <_ZN20AnimatorTreeSelectorC2Ev>:
  332bac:	b570      	push	{r4, r5, r6, lr}
  332bae:	4b0d      	ldr	r3, [pc, #52]	(332be4 <_ZN20AnimatorTreeSelectorC2Ev+0x38>)
  332bb0:	4a0d      	ldr	r2, [pc, #52]	(332be8 <_ZN20AnimatorTreeSelectorC2Ev+0x3c>)
  332bb2:	2500      	movs	r5, #0
  332bb4:	447b      	add	r3, pc
  332bb6:	589a      	ldr	r2, [r3, r2]
  332bb8:	2301      	movs	r3, #1
  332bba:	425b      	negs	r3, r3
  332bbc:	3208      	adds	r2, #8
  332bbe:	1c04      	adds	r4, r0, #0
  332bc0:	6002      	str	r2, [r0, #0]
  332bc2:	61c3      	str	r3, [r0, #28]
  332bc4:	6445      	str	r5, [r0, #68]
  332bc6:	6485      	str	r5, [r0, #72]
  332bc8:	6545      	str	r5, [r0, #84]
  332bca:	f7ff ffaf 	bl	332b2c <_ZN20AnimatorTreeSelector14resetAnimatorsEv>
  332bce:	1c20      	adds	r0, r4, #0
  332bd0:	f7ff ffb4 	bl	332b3c <_ZN20AnimatorTreeSelector13resetBlendersEv>
  332bd4:	6065      	str	r5, [r4, #4]
  332bd6:	60a5      	str	r5, [r4, #8]
  332bd8:	60e5      	str	r5, [r4, #12]
  332bda:	6125      	str	r5, [r4, #16]
  332bdc:	6165      	str	r5, [r4, #20]
  332bde:	61a5      	str	r5, [r4, #24]
  332be0:	1c20      	adds	r0, r4, #0
  332be2:	bd70      	pop	{r4, r5, r6, pc}
  332be4:	00340fd0 	.word	0x00340fd0
  332be8:	0000126c 	.word	0x0000126c
