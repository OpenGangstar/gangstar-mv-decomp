/* _ZNK13StringManager17isPackSheetLoadedEjj
 * StringManager::isPackSheetLoaded(unsigned int, unsigned int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52194
 * Address: 0x00365e41  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52194
 * Status: analysis listing
 */

00365e40 <_ZNK13StringManager17isPackSheetLoadedEjj>:
  365e40:	004b      	lsls	r3, r1, #1
  365e42:	185b      	adds	r3, r3, r1
  365e44:	009b      	lsls	r3, r3, #2
  365e46:	1859      	adds	r1, r3, r1
  365e48:	1889      	adds	r1, r1, r2
  365e4a:	3102      	adds	r1, #2
  365e4c:	0089      	lsls	r1, r1, #2
  365e4e:	5808      	ldr	r0, [r1, r0]
  365e50:	1e43      	subs	r3, r0, #1
  365e52:	4198      	sbcs	r0, r3
  365e54:	4770      	bx	lr
