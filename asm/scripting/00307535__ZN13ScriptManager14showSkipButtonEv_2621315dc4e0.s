/* _ZN13ScriptManager14showSkipButtonEv
 * ScriptManager::showSkipButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70869
 * Address: 0x00307535  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70869
 * Status: analysis listing
 */

00307534 <_ZN13ScriptManager14showSkipButtonEv>:
  307534:	b510      	push	{r4, lr}
  307536:	6ac0      	ldr	r0, [r0, #44]
  307538:	2800      	cmp	r0, #0
  30753a:	d009      	beq.n	307550 <_ZN13ScriptManager14showSkipButtonEv+0x1c>
  30753c:	6803      	ldr	r3, [r0, #0]
  30753e:	691b      	ldr	r3, [r3, #16]
  307540:	4798      	blx	r3
  307542:	f04e fccb 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  307546:	2103      	movs	r1, #3
  307548:	4a02      	ldr	r2, [pc, #8]	(307554 <_ZN13ScriptManager14showSkipButtonEv+0x20>)
  30754a:	2300      	movs	r3, #0
  30754c:	f04d fe92 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  307550:	bd10      	pop	{r4, pc}
  307552:	46c0      	nop			(mov r8, r8)
  307554:	0000102d 	.word	0x0000102d
