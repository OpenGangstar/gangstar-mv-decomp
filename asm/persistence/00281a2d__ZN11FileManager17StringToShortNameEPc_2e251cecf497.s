/* _ZN11FileManager17StringToShortNameEPc
 * FileManager::StringToShortName(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52396
 * Address: 0x00281a2d  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52396
 * Status: analysis listing
 */

00281a2c <_ZN11FileManager17StringToShortNameEPc>:
  281a2c:	b510      	push	{r4, lr}
  281a2e:	1c04      	adds	r4, r0, #0
  281a30:	f7fc ed2e 	blx	27e490 <_stack+0x1fe490>
  281a34:	1c01      	adds	r1, r0, #0
  281a36:	1c20      	adds	r0, r4, #0
  281a38:	f7ff ff70 	bl	28191c <_ZN11FileManager17StringToShortNameEPci>
  281a3c:	bd10      	pop	{r4, pc}
