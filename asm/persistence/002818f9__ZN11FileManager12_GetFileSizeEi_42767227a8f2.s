/* _ZN11FileManager12_GetFileSizeEi
 * FileManager::_GetFileSize(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56635
 * Address: 0x002818f9  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56635
 * Status: analysis listing
 */

002818f8 <_ZN11FileManager12_GetFileSizeEi>:
  2818f8:	6883      	ldr	r3, [r0, #8]
  2818fa:	0109      	lsls	r1, r1, #4
  2818fc:	1859      	adds	r1, r3, r1
  2818fe:	6888      	ldr	r0, [r1, #8]
  281900:	4770      	bx	lr
