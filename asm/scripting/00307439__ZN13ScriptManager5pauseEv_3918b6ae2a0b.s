/* _ZN13ScriptManager5pauseEv
 * ScriptManager::pause()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59077
 * Address: 0x00307439  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59077
 * Status: analysis listing
 */

00307438 <_ZN13ScriptManager5pauseEv>:
  307438:	b510      	push	{r4, lr}
  30743a:	2330      	movs	r3, #48
  30743c:	2201      	movs	r2, #1
  30743e:	54c2      	strb	r2, [r0, r3]
  307440:	6c43      	ldr	r3, [r0, #68]
  307442:	2b00      	cmp	r3, #0
  307444:	d100      	bne.n	307448 <_ZN13ScriptManager5pauseEv+0x10>
  307446:	bd10      	pop	{r4, pc}
  307448:	2300      	movs	r3, #0
  30744a:	6443      	str	r3, [r0, #68]
  30744c:	f04e fd46 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  307450:	23f6      	movs	r3, #246
  307452:	005b      	lsls	r3, r3, #1
  307454:	58c3      	ldr	r3, [r0, r3]
  307456:	2200      	movs	r2, #0
  307458:	2b0a      	cmp	r3, #10
  30745a:	dc05      	bgt.n	307468 <_ZN13ScriptManager5pauseEv+0x30>
  30745c:	6813      	ldr	r3, [r2, #0]
  30745e:	1c10      	adds	r0, r2, #0
  307460:	2101      	movs	r1, #1
  307462:	689b      	ldr	r3, [r3, #8]
  307464:	4798      	blx	r3
  307466:	e7ee      	b.n	307446 <_ZN13ScriptManager5pauseEv+0xe>
  307468:	23f4      	movs	r3, #244
  30746a:	005b      	lsls	r3, r3, #1
  30746c:	58c3      	ldr	r3, [r0, r3]
  30746e:	2101      	movs	r1, #1
  307470:	6a9a      	ldr	r2, [r3, #40]
  307472:	6813      	ldr	r3, [r2, #0]
  307474:	1c10      	adds	r0, r2, #0
  307476:	689b      	ldr	r3, [r3, #8]
  307478:	4798      	blx	r3
  30747a:	e7e4      	b.n	307446 <_ZN13ScriptManager5pauseEv+0xe>
