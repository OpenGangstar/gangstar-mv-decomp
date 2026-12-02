/* _ZN13ScriptManager12playerDrivesEP7Vehicle
 * ScriptManager::playerDrives(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57105
 * Address: 0x0030749d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57105
 * Status: analysis listing
 */

0030749c <_ZN13ScriptManager12playerDrivesEP7Vehicle>:
  30749c:	b570      	push	{r4, r5, r6, lr}
  30749e:	1c04      	adds	r4, r0, #0
  3074a0:	1e0d      	subs	r5, r1, #0
  3074a2:	d003      	beq.n	3074ac <_ZN13ScriptManager12playerDrivesEP7Vehicle+0x10>
  3074a4:	f7ff fc58 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  3074a8:	2800      	cmp	r0, #0
  3074aa:	d005      	beq.n	3074b8 <_ZN13ScriptManager12playerDrivesEP7Vehicle+0x1c>
  3074ac:	1c20      	adds	r0, r4, #0
  3074ae:	f7ff ffe5 	bl	30747c <_ZN13ScriptManager11hideCarNameEv>
  3074b2:	2300      	movs	r3, #0
  3074b4:	6363      	str	r3, [r4, #52]
  3074b6:	bd70      	pop	{r4, r5, r6, pc}
  3074b8:	23e6      	movs	r3, #230
  3074ba:	005b      	lsls	r3, r3, #1
  3074bc:	58eb      	ldr	r3, [r5, r3]
  3074be:	3301      	adds	r3, #1
  3074c0:	d0f9      	beq.n	3074b6 <_ZN13ScriptManager12playerDrivesEP7Vehicle+0x1a>
  3074c2:	6aa0      	ldr	r0, [r4, #40]
  3074c4:	2119      	movs	r1, #25
  3074c6:	f05b fe11 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  3074ca:	4b01      	ldr	r3, [pc, #4]	(3074d0 <_ZN13ScriptManager12playerDrivesEP7Vehicle+0x34>)
  3074cc:	6363      	str	r3, [r4, #52]
  3074ce:	e7f2      	b.n	3074b6 <_ZN13ScriptManager12playerDrivesEP7Vehicle+0x1a>
  3074d0:	00000bb8 	.word	0x00000bb8
