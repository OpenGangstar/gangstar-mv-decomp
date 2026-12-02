/* _ZN11FileManager26_Debug_GetLoadedRessourcesEPi
 * FileManager::_Debug_GetLoadedRessources(int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58031
 * Address: 0x002819c5  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58031
 * Status: analysis listing
 */

002819c4 <_ZN11FileManager26_Debug_GetLoadedRessourcesEPi>:
  2819c4:	b570      	push	{r4, r5, r6, lr}
  2819c6:	6806      	ldr	r6, [r0, #0]
  2819c8:	1c03      	adds	r3, r0, #0
  2819ca:	2000      	movs	r0, #0
  2819cc:	6832      	ldr	r2, [r6, #0]
  2819ce:	2a00      	cmp	r2, #0
  2819d0:	dd0e      	ble.n	2819f0 <_ZN11FileManager26_Debug_GetLoadedRessourcesEPi+0x2c>
  2819d2:	2200      	movs	r2, #0
  2819d4:	689d      	ldr	r5, [r3, #8]
  2819d6:	0114      	lsls	r4, r2, #4
  2819d8:	192c      	adds	r4, r5, r4
  2819da:	7b24      	ldrb	r4, [r4, #12]
  2819dc:	2c00      	cmp	r4, #0
  2819de:	d003      	beq.n	2819e8 <_ZN11FileManager26_Debug_GetLoadedRessourcesEPi+0x24>
  2819e0:	0084      	lsls	r4, r0, #2
  2819e2:	5062      	str	r2, [r4, r1]
  2819e4:	681e      	ldr	r6, [r3, #0]
  2819e6:	3001      	adds	r0, #1
  2819e8:	6834      	ldr	r4, [r6, #0]
  2819ea:	3201      	adds	r2, #1
  2819ec:	4294      	cmp	r4, r2
  2819ee:	dcf1      	bgt.n	2819d4 <_ZN11FileManager26_Debug_GetLoadedRessourcesEPi+0x10>
  2819f0:	bd70      	pop	{r4, r5, r6, pc}
