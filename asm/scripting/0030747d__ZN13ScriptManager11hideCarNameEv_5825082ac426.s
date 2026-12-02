/* _ZN13ScriptManager11hideCarNameEv
 * ScriptManager::hideCarName()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71300
 * Address: 0x0030747d  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71300
 * Status: analysis listing
 */

0030747c <_ZN13ScriptManager11hideCarNameEv>:
  30747c:	b510      	push	{r4, lr}
  30747e:	2401      	movs	r4, #1
  307480:	4264      	negs	r4, r4
  307482:	1c21      	adds	r1, r4, #0
  307484:	6a80      	ldr	r0, [r0, #40]
  307486:	f05b fe31 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  30748a:	f04e fd27 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  30748e:	2100      	movs	r1, #0
  307490:	1c22      	adds	r2, r4, #0
  307492:	2300      	movs	r3, #0
  307494:	f04d feee 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  307498:	bd10      	pop	{r4, pc}
