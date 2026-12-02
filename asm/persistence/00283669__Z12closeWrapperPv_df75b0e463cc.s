/* _Z12closeWrapperPv
 * closeWrapper(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60540
 * Address: 0x00283669  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:closeWrapper; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60540
 * Status: analysis listing
 */

00283668 <_Z12closeWrapperPv>:
  283668:	b510      	push	{r4, lr}
  28366a:	f7fe fd3f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  28366e:	bd10      	pop	{r4, pc}
