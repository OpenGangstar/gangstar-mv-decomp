/* _ZN6Script3runEv
 * Script::run()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60821
 * Address: 0x002e7be1  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60821
 * Status: analysis listing
 */

002e7be0 <_ZN6Script3runEv>:
  2e7be0:	b510      	push	{r4, lr}
  2e7be2:	2201      	movs	r2, #1
  2e7be4:	4252      	negs	r2, r2
  2e7be6:	2102      	movs	r1, #2
  2e7be8:	f7ff ff8a 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  2e7bec:	bd10      	pop	{r4, pc}
