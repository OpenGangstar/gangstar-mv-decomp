/* _ZN13ScriptManager15lockWantedLevelEiib
 * ScriptManager::lockWantedLevel(int, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49916
 * Address: 0x003072b5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49916
 * Status: analysis listing
 */

003072b4 <_ZN13ScriptManager15lockWantedLevelEiib>:
  3072b4:	b570      	push	{r4, r5, r6, lr}
  3072b6:	4809      	ldr	r0, [pc, #36]	(3072dc <_ZN13ScriptManager15lockWantedLevelEiib+0x28>)
  3072b8:	1c1d      	adds	r5, r3, #0
  3072ba:	4b09      	ldr	r3, [pc, #36]	(3072e0 <_ZN13ScriptManager15lockWantedLevelEiib+0x2c>)
  3072bc:	4478      	add	r0, pc
  3072be:	1c16      	adds	r6, r2, #0
  3072c0:	58c4      	ldr	r4, [r0, r3]
  3072c2:	6021      	str	r1, [r4, #0]
  3072c4:	f781 f9aa 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  3072c8:	6843      	ldr	r3, [r0, #4]
  3072ca:	60e6      	str	r6, [r4, #12]
  3072cc:	7465      	strb	r5, [r4, #17]
  3072ce:	6063      	str	r3, [r4, #4]
  3072d0:	2301      	movs	r3, #1
  3072d2:	74a3      	strb	r3, [r4, #18]
  3072d4:	2300      	movs	r3, #0
  3072d6:	7423      	strb	r3, [r4, #16]
  3072d8:	bd70      	pop	{r4, r5, r6, pc}
  3072da:	46c0      	nop			(mov r8, r8)
  3072dc:	0036c8c8 	.word	0x0036c8c8
  3072e0:	00002948 	.word	0x00002948
