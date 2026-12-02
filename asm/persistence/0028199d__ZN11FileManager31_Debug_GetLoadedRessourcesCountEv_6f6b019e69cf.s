/* _ZN11FileManager31_Debug_GetLoadedRessourcesCountEv
 * FileManager::_Debug_GetLoadedRessourcesCount()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57219
 * Address: 0x0028199d  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57219
 * Status: analysis listing
 */

0028199c <_ZN11FileManager31_Debug_GetLoadedRessourcesCountEv>:
  28199c:	b530      	push	{r4, r5, lr}
  28199e:	6803      	ldr	r3, [r0, #0]
  2819a0:	2200      	movs	r2, #0
  2819a2:	681c      	ldr	r4, [r3, #0]
  2819a4:	2c00      	cmp	r4, #0
  2819a6:	dd0a      	ble.n	2819be <_ZN11FileManager31_Debug_GetLoadedRessourcesCountEv+0x22>
  2819a8:	6880      	ldr	r0, [r0, #8]
  2819aa:	2300      	movs	r3, #0
  2819ac:	0119      	lsls	r1, r3, #4
  2819ae:	1841      	adds	r1, r0, r1
  2819b0:	7b09      	ldrb	r1, [r1, #12]
  2819b2:	3301      	adds	r3, #1
  2819b4:	1e4d      	subs	r5, r1, #1
  2819b6:	41a9      	sbcs	r1, r5
  2819b8:	1852      	adds	r2, r2, r1
  2819ba:	42a3      	cmp	r3, r4
  2819bc:	d1f6      	bne.n	2819ac <_ZN11FileManager31_Debug_GetLoadedRessourcesCountEv+0x10>
  2819be:	1c10      	adds	r0, r2, #0
  2819c0:	bd30      	pop	{r4, r5, pc}
