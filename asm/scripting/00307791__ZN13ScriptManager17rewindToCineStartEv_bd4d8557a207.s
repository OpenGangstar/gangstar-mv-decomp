/* _ZN13ScriptManager17rewindToCineStartEv
 * ScriptManager::rewindToCineStart()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70389
 * Address: 0x00307791  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70389
 * Status: analysis listing
 */

00307790 <_ZN13ScriptManager17rewindToCineStartEv>:
  307790:	b5f0      	push	{r4, r5, r6, r7, lr}
  307792:	4657      	mov	r7, sl
  307794:	464e      	mov	r6, r9
  307796:	4645      	mov	r5, r8
  307798:	b4e0      	push	{r5, r6, r7}
  30779a:	4b1f      	ldr	r3, [pc, #124]	(307818 <_ZN13ScriptManager17rewindToCineStartEv+0x88>)
  30779c:	4a1f      	ldr	r2, [pc, #124]	(30781c <_ZN13ScriptManager17rewindToCineStartEv+0x8c>)
  30779e:	27be      	movs	r7, #190
  3077a0:	447b      	add	r3, pc
  3077a2:	5899      	ldr	r1, [r3, r2]
  3077a4:	4a1e      	ldr	r2, [pc, #120]	(307820 <_ZN13ScriptManager17rewindToCineStartEv+0x90>)
  3077a6:	00bf      	lsls	r7, r7, #2
  3077a8:	1c05      	adds	r5, r0, #0
  3077aa:	600a      	str	r2, [r1, #0]
  3077ac:	491d      	ldr	r1, [pc, #116]	(307824 <_ZN13ScriptManager17rewindToCineStartEv+0x94>)
  3077ae:	5859      	ldr	r1, [r3, r1]
  3077b0:	600a      	str	r2, [r1, #0]
  3077b2:	4a1d      	ldr	r2, [pc, #116]	(307828 <_ZN13ScriptManager17rewindToCineStartEv+0x98>)
  3077b4:	589b      	ldr	r3, [r3, r2]
  3077b6:	681a      	ldr	r2, [r3, #0]
  3077b8:	4b1c      	ldr	r3, [pc, #112]	(30782c <_ZN13ScriptManager17rewindToCineStartEv+0x9c>)
  3077ba:	58d3      	ldr	r3, [r2, r3]
  3077bc:	469a      	mov	sl, r3
  3077be:	59c3      	ldr	r3, [r0, r7]
  3077c0:	2b00      	cmp	r3, #0
  3077c2:	dd23      	ble.n	30780c <_ZN13ScriptManager17rewindToCineStartEv+0x7c>
  3077c4:	26ba      	movs	r6, #186
  3077c6:	2224      	movs	r2, #36
  3077c8:	2400      	movs	r4, #0
  3077ca:	00b6      	lsls	r6, r6, #2
  3077cc:	4691      	mov	r9, r2
  3077ce:	e003      	b.n	3077d8 <_ZN13ScriptManager17rewindToCineStartEv+0x48>
  3077d0:	59eb      	ldr	r3, [r5, r7]
  3077d2:	3401      	adds	r4, #1
  3077d4:	42a3      	cmp	r3, r4
  3077d6:	dd19      	ble.n	30780c <_ZN13ScriptManager17rewindToCineStartEv+0x7c>
  3077d8:	00a3      	lsls	r3, r4, #2
  3077da:	4698      	mov	r8, r3
  3077dc:	59ab      	ldr	r3, [r5, r6]
  3077de:	4642      	mov	r2, r8
  3077e0:	5898      	ldr	r0, [r3, r2]
  3077e2:	6a03      	ldr	r3, [r0, #32]
  3077e4:	4553      	cmp	r3, sl
  3077e6:	d1f3      	bne.n	3077d0 <_ZN13ScriptManager17rewindToCineStartEv+0x40>
  3077e8:	464a      	mov	r2, r9
  3077ea:	5c83      	ldrb	r3, [r0, r2]
  3077ec:	2b00      	cmp	r3, #0
  3077ee:	d0ef      	beq.n	3077d0 <_ZN13ScriptManager17rewindToCineStartEv+0x40>
  3077f0:	f7e0 f9b6 	bl	2e7b60 <_ZNK6Script8getStateEv>
  3077f4:	2802      	cmp	r0, #2
  3077f6:	d1eb      	bne.n	3077d0 <_ZN13ScriptManager17rewindToCineStartEv+0x40>
  3077f8:	59ab      	ldr	r3, [r5, r6]
  3077fa:	4642      	mov	r2, r8
  3077fc:	2158      	movs	r1, #88
  3077fe:	5898      	ldr	r0, [r3, r2]
  307800:	f7e0 f9fa 	bl	2e7bf8 <_ZN6Script8rewindToEi>
  307804:	59eb      	ldr	r3, [r5, r7]
  307806:	3401      	adds	r4, #1
  307808:	42a3      	cmp	r3, r4
  30780a:	dce5      	bgt.n	3077d8 <_ZN13ScriptManager17rewindToCineStartEv+0x48>
  30780c:	bc1c      	pop	{r2, r3, r4}
  30780e:	4690      	mov	r8, r2
  307810:	4699      	mov	r9, r3
  307812:	46a2      	mov	sl, r4
  307814:	bdf0      	pop	{r4, r5, r6, r7, pc}
  307816:	46c0      	nop			(mov r8, r8)
  307818:	0036c3e4 	.word	0x0036c3e4
  30781c:	00000a9c 	.word	0x00000a9c
  307820:	fffffc19 	.word	0xfffffc19
  307824:	0000103c 	.word	0x0000103c
  307828:	00002844 	.word	0x00002844
  30782c:	00000754 	.word	0x00000754
