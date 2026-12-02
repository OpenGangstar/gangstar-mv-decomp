/* _Z10GlitchFreePv
 * GlitchFree(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63738
 * Address: 0x00281455  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlitchFree
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63738
 * Status: analysis listing
 */

00281454 <_Z10GlitchFreePv>:
  281454:	b510      	push	{r4, lr}
  281456:	2100      	movs	r1, #0
  281458:	f7ff ffae 	bl	2813b8 <_Z10CustomFreePvi>
  28145c:	bd10      	pop	{r4, pc}
