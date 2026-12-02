/* _ZN11FileManager11_GetDvdNameEi
 * FileManager::_GetDvdName(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51161
 * Address: 0x00281905  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51161
 * Status: analysis listing
 */

00281904 <_ZN11FileManager11_GetDvdNameEi>:
  281904:	6803      	ldr	r3, [r0, #0]
  281906:	00c9      	lsls	r1, r1, #3
  281908:	685b      	ldr	r3, [r3, #4]
  28190a:	58c8      	ldr	r0, [r1, r3]
  28190c:	4770      	bx	lr
