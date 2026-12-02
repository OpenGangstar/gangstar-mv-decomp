/* _Z11tellWrapperPv
 * tellWrapper(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50888
 * Address: 0x002836c1  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:tellWrapper; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50888
 * Status: analysis listing
 */

002836c0 <_Z11tellWrapperPv>:
  2836c0:	b510      	push	{r4, lr}
  2836c2:	6803      	ldr	r3, [r0, #0]
  2836c4:	6a5b      	ldr	r3, [r3, #36]
  2836c6:	4798      	blx	r3
  2836c8:	bd10      	pop	{r4, pc}
