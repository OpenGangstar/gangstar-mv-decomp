/* _ZN6Script6resumeEv
 * Script::resume()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64692
 * Address: 0x002e7b65  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64692
 * Status: analysis listing
 */

002e7b64 <_ZN6Script6resumeEv>:
  2e7b64:	b510      	push	{r4, lr}
  2e7b66:	1c04      	adds	r4, r0, #0
  2e7b68:	f7ff fffa 	bl	2e7b60 <_ZNK6Script8getStateEv>
  2e7b6c:	2804      	cmp	r0, #4
  2e7b6e:	d000      	beq.n	2e7b72 <_ZN6Script6resumeEv+0xe>
  2e7b70:	bd10      	pop	{r4, pc}
  2e7b72:	68a2      	ldr	r2, [r4, #8]
  2e7b74:	6923      	ldr	r3, [r4, #16]
  2e7b76:	0092      	lsls	r2, r2, #2
  2e7b78:	58d0      	ldr	r0, [r2, r3]
  2e7b7a:	6803      	ldr	r3, [r0, #0]
  2e7b7c:	699b      	ldr	r3, [r3, #24]
  2e7b7e:	4798      	blx	r3
  2e7b80:	2201      	movs	r2, #1
  2e7b82:	1c20      	adds	r0, r4, #0
  2e7b84:	2102      	movs	r1, #2
  2e7b86:	4252      	negs	r2, r2
  2e7b88:	f7ff ffba 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  2e7b8c:	e7f0      	b.n	2e7b70 <_ZN6Script6resumeEv+0xc>
