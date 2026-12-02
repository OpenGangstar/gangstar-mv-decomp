/* _ZNK11Persistence11BlockString4SizeEv
 * Persistence::BlockString::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64469
 * Address: 0x002ca6b5  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64469
 * Status: analysis listing
 */

002ca6b4 <_ZNK11Persistence11BlockString4SizeEv>:
  2ca6b4:	b510      	push	{r4, lr}
  2ca6b6:	1c04      	adds	r4, r0, #0
  2ca6b8:	f7ff ffd2 	bl	2ca660 <_ZNK11Persistence5Block4SizeEv>
  2ca6bc:	68e3      	ldr	r3, [r4, #12]
  2ca6be:	3304      	adds	r3, #4
  2ca6c0:	1818      	adds	r0, r3, r0
  2ca6c2:	bd10      	pop	{r4, pc}
