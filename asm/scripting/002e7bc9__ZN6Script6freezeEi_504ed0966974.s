/* _ZN6Script6freezeEi
 * Script::freeze(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71042
 * Address: 0x002e7bc9  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71042
 * Status: analysis listing
 */

002e7bc8 <_ZN6Script6freezeEi>:
  2e7bc8:	b510      	push	{r4, lr}
  2e7bca:	1c04      	adds	r4, r0, #0
  2e7bcc:	f7ff ff78 	bl	2e7ac0 <_ZN6Script6rewindEi>
  2e7bd0:	2201      	movs	r2, #1
  2e7bd2:	4252      	negs	r2, r2
  2e7bd4:	1c20      	adds	r0, r4, #0
  2e7bd6:	2101      	movs	r1, #1
  2e7bd8:	f7ff ff92 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  2e7bdc:	bd10      	pop	{r4, pc}
