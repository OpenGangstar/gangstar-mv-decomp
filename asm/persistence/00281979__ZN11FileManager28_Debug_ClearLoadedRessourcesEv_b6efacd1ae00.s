/* _ZN11FileManager28_Debug_ClearLoadedRessourcesEv
 * FileManager::_Debug_ClearLoadedRessources()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71587
 * Address: 0x00281979  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71587
 * Status: analysis listing
 */

00281978 <_ZN11FileManager28_Debug_ClearLoadedRessourcesEv>:
  281978:	b510      	push	{r4, lr}
  28197a:	6803      	ldr	r3, [r0, #0]
  28197c:	681b      	ldr	r3, [r3, #0]
  28197e:	2b00      	cmp	r3, #0
  281980:	dd0a      	ble.n	281998 <_ZN11FileManager28_Debug_ClearLoadedRessourcesEv+0x20>
  281982:	2300      	movs	r3, #0
  281984:	2400      	movs	r4, #0
  281986:	6881      	ldr	r1, [r0, #8]
  281988:	011a      	lsls	r2, r3, #4
  28198a:	3301      	adds	r3, #1
  28198c:	188a      	adds	r2, r1, r2
  28198e:	7314      	strb	r4, [r2, #12]
  281990:	6802      	ldr	r2, [r0, #0]
  281992:	6812      	ldr	r2, [r2, #0]
  281994:	429a      	cmp	r2, r3
  281996:	dcf6      	bgt.n	281986 <_ZN11FileManager28_Debug_ClearLoadedRessourcesEv+0xe>
  281998:	bd10      	pop	{r4, pc}
