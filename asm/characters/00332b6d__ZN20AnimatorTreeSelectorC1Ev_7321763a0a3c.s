/* _ZN20AnimatorTreeSelectorC1Ev
 * AnimatorTreeSelector::AnimatorTreeSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52609
 * Address: 0x00332b6d  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52609
 * Status: analysis listing
 */

00332b6c <_ZN20AnimatorTreeSelectorC1Ev>:
  332b6c:	b570      	push	{r4, r5, r6, lr}
  332b6e:	4b0d      	ldr	r3, [pc, #52]	(332ba4 <_ZN20AnimatorTreeSelectorC1Ev+0x38>)
  332b70:	4a0d      	ldr	r2, [pc, #52]	(332ba8 <_ZN20AnimatorTreeSelectorC1Ev+0x3c>)
  332b72:	2500      	movs	r5, #0
  332b74:	447b      	add	r3, pc
  332b76:	589a      	ldr	r2, [r3, r2]
  332b78:	2301      	movs	r3, #1
  332b7a:	425b      	negs	r3, r3
  332b7c:	3208      	adds	r2, #8
  332b7e:	1c04      	adds	r4, r0, #0
  332b80:	6002      	str	r2, [r0, #0]
  332b82:	61c3      	str	r3, [r0, #28]
  332b84:	6445      	str	r5, [r0, #68]
  332b86:	6485      	str	r5, [r0, #72]
  332b88:	6545      	str	r5, [r0, #84]
  332b8a:	f7ff ffcf 	bl	332b2c <_ZN20AnimatorTreeSelector14resetAnimatorsEv>
  332b8e:	1c20      	adds	r0, r4, #0
  332b90:	f7ff ffd4 	bl	332b3c <_ZN20AnimatorTreeSelector13resetBlendersEv>
  332b94:	6065      	str	r5, [r4, #4]
  332b96:	60a5      	str	r5, [r4, #8]
  332b98:	60e5      	str	r5, [r4, #12]
  332b9a:	6125      	str	r5, [r4, #16]
  332b9c:	6165      	str	r5, [r4, #20]
  332b9e:	61a5      	str	r5, [r4, #24]
  332ba0:	1c20      	adds	r0, r4, #0
  332ba2:	bd70      	pop	{r4, r5, r6, pc}
  332ba4:	00341010 	.word	0x00341010
  332ba8:	0000126c 	.word	0x0000126c
