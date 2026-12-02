/* _ZN13ScriptManager13resumeScriptsEv
 * ScriptManager::resumeScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48051
 * Address: 0x003078a9  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48051
 * Status: analysis listing
 */

003078a8 <_ZN13ScriptManager13resumeScriptsEv>:
  3078a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3078aa:	4647      	mov	r7, r8
  3078ac:	b480      	push	{r7}
  3078ae:	23be      	movs	r3, #190
  3078b0:	009b      	lsls	r3, r3, #2
  3078b2:	58c2      	ldr	r2, [r0, r3]
  3078b4:	1c05      	adds	r5, r0, #0
  3078b6:	2a00      	cmp	r2, #0
  3078b8:	dd19      	ble.n	3078ee <_ZN13ScriptManager13resumeScriptsEv+0x46>
  3078ba:	26ba      	movs	r6, #186
  3078bc:	2400      	movs	r4, #0
  3078be:	00b6      	lsls	r6, r6, #2
  3078c0:	4698      	mov	r8, r3
  3078c2:	e004      	b.n	3078ce <_ZN13ScriptManager13resumeScriptsEv+0x26>
  3078c4:	4642      	mov	r2, r8
  3078c6:	58ab      	ldr	r3, [r5, r2]
  3078c8:	3401      	adds	r4, #1
  3078ca:	42a3      	cmp	r3, r4
  3078cc:	dd0f      	ble.n	3078ee <_ZN13ScriptManager13resumeScriptsEv+0x46>
  3078ce:	59ab      	ldr	r3, [r5, r6]
  3078d0:	00a7      	lsls	r7, r4, #2
  3078d2:	59d8      	ldr	r0, [r3, r7]
  3078d4:	f7e0 f944 	bl	2e7b60 <_ZNK6Script8getStateEv>
  3078d8:	2804      	cmp	r0, #4
  3078da:	d1f3      	bne.n	3078c4 <_ZN13ScriptManager13resumeScriptsEv+0x1c>
  3078dc:	59ab      	ldr	r3, [r5, r6]
  3078de:	3401      	adds	r4, #1
  3078e0:	59d8      	ldr	r0, [r3, r7]
  3078e2:	f7e0 f93f 	bl	2e7b64 <_ZN6Script6resumeEv>
  3078e6:	4642      	mov	r2, r8
  3078e8:	58ab      	ldr	r3, [r5, r2]
  3078ea:	42a3      	cmp	r3, r4
  3078ec:	dcef      	bgt.n	3078ce <_ZN13ScriptManager13resumeScriptsEv+0x26>
  3078ee:	bc04      	pop	{r2}
  3078f0:	4690      	mov	r8, r2
  3078f2:	bdf0      	pop	{r4, r5, r6, r7, pc}
