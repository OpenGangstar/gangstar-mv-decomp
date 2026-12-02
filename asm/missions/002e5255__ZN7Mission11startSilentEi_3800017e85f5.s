/* _ZN7Mission11startSilentEi
 * Mission::startSilent(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60337
 * Address: 0x002e5255  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60337
 * Status: analysis listing
 */

002e5254 <_ZN7Mission11startSilentEi>:
  2e5254:	b570      	push	{r4, r5, r6, lr}
  2e5256:	4c0f      	ldr	r4, [pc, #60]	(2e5294 <_ZN7Mission11startSilentEi+0x40>)
  2e5258:	1c05      	adds	r5, r0, #0
  2e525a:	447c      	add	r4, pc
  2e525c:	2900      	cmp	r1, #0
  2e525e:	db02      	blt.n	2e5266 <_ZN7Mission11startSilentEi+0x12>
  2e5260:	6d43      	ldr	r3, [r0, #84]
  2e5262:	4299      	cmp	r1, r3
  2e5264:	db01      	blt.n	2e526a <_ZN7Mission11startSilentEi+0x16>
  2e5266:	2000      	movs	r0, #0
  2e5268:	bd70      	pop	{r4, r5, r6, pc}
  2e526a:	2304      	movs	r3, #4
  2e526c:	61c3      	str	r3, [r0, #28]
  2e526e:	f023 fd8b 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e5272:	1c06      	adds	r6, r0, #0
  2e5274:	f023 fd88 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e5278:	6941      	ldr	r1, [r0, #20]
  2e527a:	1c30      	adds	r0, r6, #0
  2e527c:	f021 fe02 	bl	306e84 <_ZNK13ScriptManager16isChapterStartupEPK6Script>
  2e5280:	2320      	movs	r3, #32
  2e5282:	54e8      	strb	r0, [r5, r3]
  2e5284:	4b04      	ldr	r3, [pc, #16]	(2e5298 <_ZN7Mission11startSilentEi+0x44>)
  2e5286:	58e3      	ldr	r3, [r4, r3]
  2e5288:	6818      	ldr	r0, [r3, #0]
  2e528a:	f7d1 fa55 	bl	2b6738 <_ZN11CHudManager12hideMinisaveEv>
  2e528e:	2001      	movs	r0, #1
  2e5290:	e7ea      	b.n	2e5268 <_ZN7Mission11startSilentEi+0x14>
  2e5292:	46c0      	nop			(mov r8, r8)
  2e5294:	0038e92a 	.word	0x0038e92a
  2e5298:	000034a4 	.word	0x000034a4
