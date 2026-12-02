/* _ZN13ScriptManager14hideSkipButtonEv
 * ScriptManager::hideSkipButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46951
 * Address: 0x00307515  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46951
 * Status: analysis listing
 */

00307514 <_ZN13ScriptManager14hideSkipButtonEv>:
  307514:	b510      	push	{r4, lr}
  307516:	6ac0      	ldr	r0, [r0, #44]
  307518:	2800      	cmp	r0, #0
  30751a:	d00a      	beq.n	307532 <_ZN13ScriptManager14hideSkipButtonEv+0x1e>
  30751c:	6803      	ldr	r3, [r0, #0]
  30751e:	68db      	ldr	r3, [r3, #12]
  307520:	4798      	blx	r3
  307522:	f04e fcdb 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  307526:	2201      	movs	r2, #1
  307528:	2103      	movs	r1, #3
  30752a:	4252      	negs	r2, r2
  30752c:	2300      	movs	r3, #0
  30752e:	f04d fea1 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  307532:	bd10      	pop	{r4, pc}
