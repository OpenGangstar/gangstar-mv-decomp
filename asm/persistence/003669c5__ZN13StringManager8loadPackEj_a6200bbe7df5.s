/* _ZN13StringManager8loadPackEj
 * StringManager::loadPack(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63502
 * Address: 0x003669c5  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63502
 * Status: analysis listing
 */

003669c4 <_ZN13StringManager8loadPackEj>:
  3669c4:	b570      	push	{r4, r5, r6, lr}
  3669c6:	1c05      	adds	r5, r0, #0
  3669c8:	1c0c      	adds	r4, r1, #0
  3669ca:	f7ff fa31 	bl	365e30 <_ZNK13StringManager12isPackLoadedEj>
  3669ce:	2800      	cmp	r0, #0
  3669d0:	d104      	bne.n	3669dc <_ZN13StringManager8loadPackEj+0x18>
  3669d2:	1c28      	adds	r0, r5, #0
  3669d4:	1c21      	adds	r1, r4, #0
  3669d6:	2200      	movs	r2, #0
  3669d8:	f7ff fddc 	bl	366594 <_ZN13StringManager13loadPackSheetEjj>
  3669dc:	2000      	movs	r0, #0
  3669de:	bd70      	pop	{r4, r5, r6, pc}
