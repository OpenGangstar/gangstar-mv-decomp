/* _ZN13ScriptManager7onEventEPK6IEventPK12EventManager
 * ScriptManager::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59844
 * Address: 0x003080b9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59844
 * Status: analysis listing
 */

003080b8 <_ZN13ScriptManager7onEventEPK6IEventPK12EventManager>:
  3080b8:	b570      	push	{r4, r5, r6, lr}
  3080ba:	680b      	ldr	r3, [r1, #0]
  3080bc:	1c05      	adds	r5, r0, #0
  3080be:	1c08      	adds	r0, r1, #0
  3080c0:	689b      	ldr	r3, [r3, #8]
  3080c2:	1c0c      	adds	r4, r1, #0
  3080c4:	4798      	blx	r3
  3080c6:	280d      	cmp	r0, #13
  3080c8:	d000      	beq.n	3080cc <_ZN13ScriptManager7onEventEPK6IEventPK12EventManager+0x14>
  3080ca:	bd70      	pop	{r4, r5, r6, pc}
  3080cc:	68e3      	ldr	r3, [r4, #12]
  3080ce:	2b17      	cmp	r3, #23
  3080d0:	d1fb      	bne.n	3080ca <_ZN13ScriptManager7onEventEPK6IEventPK12EventManager+0x12>
  3080d2:	68a3      	ldr	r3, [r4, #8]
  3080d4:	2b02      	cmp	r3, #2
  3080d6:	d1f8      	bne.n	3080ca <_ZN13ScriptManager7onEventEPK6IEventPK12EventManager+0x12>
  3080d8:	1c28      	adds	r0, r5, #0
  3080da:	f7ff ffc5 	bl	308068 <_ZN13ScriptManager12skipCutsceneEv>
  3080de:	2300      	movs	r3, #0
  3080e0:	762b      	strb	r3, [r5, #24]
  3080e2:	e7f2      	b.n	3080ca <_ZN13ScriptManager7onEventEPK6IEventPK12EventManager+0x12>
