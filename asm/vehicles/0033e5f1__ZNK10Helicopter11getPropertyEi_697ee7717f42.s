/* _ZNK10Helicopter11getPropertyEi
 * Helicopter::getProperty(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46972
 * Address: 0x0033e5f1  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46972
 * Status: analysis listing
 */

0033e5f0 <_ZNK10Helicopter11getPropertyEi>:
  33e5f0:	b510      	push	{r4, lr}
  33e5f2:	f008 fc4b 	bl	346e8c <_ZNK7Vehicle11getPropertyEi>
  33e5f6:	bd10      	pop	{r4, pc}
