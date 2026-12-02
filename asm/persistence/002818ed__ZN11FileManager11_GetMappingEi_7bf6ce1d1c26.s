/* _ZN11FileManager11_GetMappingEi
 * FileManager::_GetMapping(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62477
 * Address: 0x002818ed  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62477
 * Status: analysis listing
 */

002818ec <_ZN11FileManager11_GetMappingEi>:
  2818ec:	6803      	ldr	r3, [r0, #0]
  2818ee:	00c9      	lsls	r1, r1, #3
  2818f0:	6858      	ldr	r0, [r3, #4]
  2818f2:	1840      	adds	r0, r0, r1
  2818f4:	4770      	bx	lr
