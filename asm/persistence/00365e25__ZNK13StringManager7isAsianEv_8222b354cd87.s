/* _ZNK13StringManager7isAsianEv
 * StringManager::isAsian() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52304
 * Address: 0x00365e25  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52304
 * Status: analysis listing
 */

00365e24 <_ZNK13StringManager7isAsianEv>:
  365e24:	b510      	push	{r4, lr}
  365e26:	6840      	ldr	r0, [r0, #4]
  365e28:	f7ff fff4 	bl	365e14 <_ZN13StringManager7isAsianEi>
  365e2c:	bd10      	pop	{r4, pc}
