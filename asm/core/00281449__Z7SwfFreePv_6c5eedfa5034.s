/* _Z7SwfFreePv
 * SwfFree(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72464
 * Address: 0x00281449  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SwfFree
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72464
 * Status: analysis listing
 */

00281448 <_Z7SwfFreePv>:
  281448:	b510      	push	{r4, lr}
  28144a:	2100      	movs	r1, #0
  28144c:	f7ff ffb4 	bl	2813b8 <_Z10CustomFreePvi>
  281450:	bd10      	pop	{r4, pc}
