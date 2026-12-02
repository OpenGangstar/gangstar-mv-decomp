/* _ZN11FileManager8_GetNameEi
 * FileManager::_GetName(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62951
 * Address: 0x00281911  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62951
 * Status: analysis listing
 */

00281910 <_ZN11FileManager8_GetNameEi>:
  281910:	6803      	ldr	r3, [r0, #0]
  281912:	00c9      	lsls	r1, r1, #3
  281914:	685b      	ldr	r3, [r3, #4]
  281916:	1859      	adds	r1, r3, r1
  281918:	6848      	ldr	r0, [r1, #4]
  28191a:	4770      	bx	lr
