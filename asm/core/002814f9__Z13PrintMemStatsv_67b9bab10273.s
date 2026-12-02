/* _Z13PrintMemStatsv
 * PrintMemStats()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49071
 * Address: 0x002814f9  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:PrintMemStats
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49071
 * Status: analysis listing
 */

002814f8 <_Z13PrintMemStatsv>:
  2814f8:	b510      	push	{r4, lr}
  2814fa:	f7ff feaf 	bl	28125c <_Z9GetMemMgrv>
  2814fe:	bd10      	pop	{r4, pc}
