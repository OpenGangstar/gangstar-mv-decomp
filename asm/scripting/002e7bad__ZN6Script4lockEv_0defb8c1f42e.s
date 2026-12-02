/* _ZN6Script4lockEv
 * Script::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63439
 * Address: 0x002e7bad  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63439
 * Status: analysis listing
 */

002e7bac <_ZN6Script4lockEv>:
  2e7bac:	b570      	push	{r4, r5, r6, lr}
  2e7bae:	2401      	movs	r4, #1
  2e7bb0:	4264      	negs	r4, r4
  2e7bb2:	1c05      	adds	r5, r0, #0
  2e7bb4:	1c21      	adds	r1, r4, #0
  2e7bb6:	f7ff ff83 	bl	2e7ac0 <_ZN6Script6rewindEi>
  2e7bba:	1c28      	adds	r0, r5, #0
  2e7bbc:	2100      	movs	r1, #0
  2e7bbe:	1c22      	adds	r2, r4, #0
  2e7bc0:	f7ff ff9e 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  2e7bc4:	bd70      	pop	{r4, r5, r6, pc}
