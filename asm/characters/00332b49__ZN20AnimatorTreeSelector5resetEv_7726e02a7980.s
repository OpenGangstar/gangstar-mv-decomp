/* _ZN20AnimatorTreeSelector5resetEv
 * AnimatorTreeSelector::reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58380
 * Address: 0x00332b49  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58380
 * Status: analysis listing
 */

00332b48 <_ZN20AnimatorTreeSelector5resetEv>:
  332b48:	b570      	push	{r4, r5, r6, lr}
  332b4a:	2301      	movs	r3, #1
  332b4c:	2500      	movs	r5, #0
  332b4e:	425b      	negs	r3, r3
  332b50:	1c04      	adds	r4, r0, #0
  332b52:	61c3      	str	r3, [r0, #28]
  332b54:	6445      	str	r5, [r0, #68]
  332b56:	6485      	str	r5, [r0, #72]
  332b58:	6545      	str	r5, [r0, #84]
  332b5a:	f7ff ffe7 	bl	332b2c <_ZN20AnimatorTreeSelector14resetAnimatorsEv>
  332b5e:	1c20      	adds	r0, r4, #0
  332b60:	f7ff ffec 	bl	332b3c <_ZN20AnimatorTreeSelector13resetBlendersEv>
  332b64:	64e5      	str	r5, [r4, #76]
  332b66:	6525      	str	r5, [r4, #80]
  332b68:	bd70      	pop	{r4, r5, r6, pc}
