/* _Z15UpdateMemValuesv
 * UpdateMemValues()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71135
 * Address: 0x00281501  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:UpdateMemValues
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71135
 * Status: analysis listing
 */

00281500 <_Z15UpdateMemValuesv>:
  281500:	b510      	push	{r4, lr}
  281502:	f7ff feab 	bl	28125c <_Z9GetMemMgrv>
  281506:	bd10      	pop	{r4, pc}
