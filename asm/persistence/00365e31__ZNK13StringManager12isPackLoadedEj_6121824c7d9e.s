/* _ZNK13StringManager12isPackLoadedEj
 * StringManager::isPackLoaded(unsigned int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71837
 * Address: 0x00365e31  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71837
 * Status: analysis listing
 */

00365e30 <_ZNK13StringManager12isPackLoadedEj>:
  365e30:	2334      	movs	r3, #52
  365e32:	4359      	muls	r1, r3
  365e34:	1840      	adds	r0, r0, r1
  365e36:	6880      	ldr	r0, [r0, #8]
  365e38:	1e43      	subs	r3, r0, #1
  365e3a:	4198      	sbcs	r0, r3
  365e3c:	4770      	bx	lr
