/* _ZN13ScriptManager11hideLoadingEv
 * ScriptManager::hideLoading()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62617
 * Address: 0x003074d5  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62617
 * Status: analysis listing
 */

003074d4 <_ZN13ScriptManager11hideLoadingEv>:
  3074d4:	b510      	push	{r4, lr}
  3074d6:	f04e fd01 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3074da:	2201      	movs	r2, #1
  3074dc:	4252      	negs	r2, r2
  3074de:	2116      	movs	r1, #22
  3074e0:	2300      	movs	r3, #0
  3074e2:	f04d fec7 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  3074e6:	bd10      	pop	{r4, pc}
