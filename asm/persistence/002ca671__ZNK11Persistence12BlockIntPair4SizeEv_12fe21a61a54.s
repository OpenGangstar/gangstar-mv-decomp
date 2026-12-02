/* _ZNK11Persistence12BlockIntPair4SizeEv
 * Persistence::BlockIntPair::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49382
 * Address: 0x002ca671  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49382
 * Status: analysis listing
 */

002ca670 <_ZNK11Persistence12BlockIntPair4SizeEv>:
  2ca670:	b510      	push	{r4, lr}
  2ca672:	f7ff fff5 	bl	2ca660 <_ZNK11Persistence5Block4SizeEv>
  2ca676:	3008      	adds	r0, #8
  2ca678:	bd10      	pop	{r4, pc}
