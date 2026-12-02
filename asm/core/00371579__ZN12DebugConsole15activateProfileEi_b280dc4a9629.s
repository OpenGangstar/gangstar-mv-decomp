/* _ZN12DebugConsole15activateProfileEi
 * DebugConsole::activateProfile(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63553
 * Address: 0x00371579  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63553
 * Status: analysis listing
 */

00371578 <_ZN12DebugConsole15activateProfileEi>:
  371578:	b570      	push	{r4, r5, r6, lr}
  37157a:	4c10      	ldr	r4, [pc, #64]	(3715bc <_ZN12DebugConsole15activateProfileEi+0x44>)
  37157c:	447c      	add	r4, pc
  37157e:	1e0d      	subs	r5, r1, #0
  371580:	dd12      	ble.n	3715a8 <_ZN12DebugConsole15activateProfileEi+0x30>
  371582:	4b0f      	ldr	r3, [pc, #60]	(3715c0 <_ZN12DebugConsole15activateProfileEi+0x48>)
  371584:	58e3      	ldr	r3, [r4, r3]
  371586:	681a      	ldr	r2, [r3, #0]
  371588:	685b      	ldr	r3, [r3, #4]
  37158a:	1a9b      	subs	r3, r3, r2
  37158c:	109b      	asrs	r3, r3, #2
  37158e:	429d      	cmp	r5, r3
  371590:	d20a      	bcs.n	3715a8 <_ZN12DebugConsole15activateProfileEi+0x30>
  371592:	00ab      	lsls	r3, r5, #2
  371594:	5898      	ldr	r0, [r3, r2]
  371596:	7903      	ldrb	r3, [r0, #4]
  371598:	2b00      	cmp	r3, #0
  37159a:	d106      	bne.n	3715aa <_ZN12DebugConsole15activateProfileEi+0x32>
  37159c:	6803      	ldr	r3, [r0, #0]
  37159e:	681b      	ldr	r3, [r3, #0]
  3715a0:	4798      	blx	r3
  3715a2:	4b08      	ldr	r3, [pc, #32]	(3715c4 <_ZN12DebugConsole15activateProfileEi+0x4c>)
  3715a4:	58e3      	ldr	r3, [r4, r3]
  3715a6:	601d      	str	r5, [r3, #0]
  3715a8:	bd70      	pop	{r4, r5, r6, pc}
  3715aa:	6803      	ldr	r3, [r0, #0]
  3715ac:	685b      	ldr	r3, [r3, #4]
  3715ae:	4798      	blx	r3
  3715b0:	4b04      	ldr	r3, [pc, #16]	(3715c4 <_ZN12DebugConsole15activateProfileEi+0x4c>)
  3715b2:	2200      	movs	r2, #0
  3715b4:	58e3      	ldr	r3, [r4, r3]
  3715b6:	601a      	str	r2, [r3, #0]
  3715b8:	e7f6      	b.n	3715a8 <_ZN12DebugConsole15activateProfileEi+0x30>
  3715ba:	46c0      	nop			(mov r8, r8)
  3715bc:	00302608 	.word	0x00302608
  3715c0:	00001e88 	.word	0x00001e88
  3715c4:	00003280 	.word	0x00003280
