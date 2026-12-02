/* _ZN6Script7suspendEv
 * Script::suspend()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50638
 * Address: 0x002e7b41  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50638
 * Status: analysis listing
 */

002e7b40 <_ZN6Script7suspendEv>:
  2e7b40:	b510      	push	{r4, lr}
  2e7b42:	6882      	ldr	r2, [r0, #8]
  2e7b44:	6903      	ldr	r3, [r0, #16]
  2e7b46:	1c04      	adds	r4, r0, #0
  2e7b48:	0092      	lsls	r2, r2, #2
  2e7b4a:	58d0      	ldr	r0, [r2, r3]
  2e7b4c:	6803      	ldr	r3, [r0, #0]
  2e7b4e:	695b      	ldr	r3, [r3, #20]
  2e7b50:	4798      	blx	r3
  2e7b52:	2201      	movs	r2, #1
  2e7b54:	4252      	negs	r2, r2
  2e7b56:	1c20      	adds	r0, r4, #0
  2e7b58:	2104      	movs	r1, #4
  2e7b5a:	f7ff ffd1 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  2e7b5e:	bd10      	pop	{r4, pc}
