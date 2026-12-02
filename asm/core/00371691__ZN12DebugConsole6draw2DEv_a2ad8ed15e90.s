/* _ZN12DebugConsole6draw2DEv
 * DebugConsole::draw2D()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60603
 * Address: 0x00371691  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60603
 * Status: analysis listing
 */

00371690 <_ZN12DebugConsole6draw2DEv>:
  371690:	b570      	push	{r4, r5, r6, lr}
  371692:	f710 feb9 	bl	282408 <_ZN11Application11GetInstanceEv>
  371696:	4b10      	ldr	r3, [pc, #64]	(3716d8 <_ZN12DebugConsole6draw2DEv+0x48>)
  371698:	4c10      	ldr	r4, [pc, #64]	(3716dc <_ZN12DebugConsole6draw2DEv+0x4c>)
  37169a:	4a11      	ldr	r2, [pc, #68]	(3716e0 <_ZN12DebugConsole6draw2DEv+0x50>)
  37169c:	58c3      	ldr	r3, [r0, r3]
  37169e:	447c      	add	r4, pc
  3716a0:	58a2      	ldr	r2, [r4, r2]
  3716a2:	691d      	ldr	r5, [r3, #16]
  3716a4:	2101      	movs	r1, #1
  3716a6:	682b      	ldr	r3, [r5, #0]
  3716a8:	1c28      	adds	r0, r5, #0
  3716aa:	6cdb      	ldr	r3, [r3, #76]
  3716ac:	4798      	blx	r3
  3716ae:	4b0d      	ldr	r3, [pc, #52]	(3716e4 <_ZN12DebugConsole6draw2DEv+0x54>)
  3716b0:	58e3      	ldr	r3, [r4, r3]
  3716b2:	681b      	ldr	r3, [r3, #0]
  3716b4:	2b00      	cmp	r3, #0
  3716b6:	dd0d      	ble.n	3716d4 <_ZN12DebugConsole6draw2DEv+0x44>
  3716b8:	4a0b      	ldr	r2, [pc, #44]	(3716e8 <_ZN12DebugConsole6draw2DEv+0x58>)
  3716ba:	58a2      	ldr	r2, [r4, r2]
  3716bc:	6811      	ldr	r1, [r2, #0]
  3716be:	6852      	ldr	r2, [r2, #4]
  3716c0:	1a52      	subs	r2, r2, r1
  3716c2:	1092      	asrs	r2, r2, #2
  3716c4:	4293      	cmp	r3, r2
  3716c6:	d205      	bcs.n	3716d4 <_ZN12DebugConsole6draw2DEv+0x44>
  3716c8:	009b      	lsls	r3, r3, #2
  3716ca:	5858      	ldr	r0, [r3, r1]
  3716cc:	1c29      	adds	r1, r5, #0
  3716ce:	6803      	ldr	r3, [r0, #0]
  3716d0:	695b      	ldr	r3, [r3, #20]
  3716d2:	4798      	blx	r3
  3716d4:	bd70      	pop	{r4, r5, r6, pc}
  3716d6:	46c0      	nop			(mov r8, r8)
  3716d8:	000179bc 	.word	0x000179bc
  3716dc:	003024e6 	.word	0x003024e6
  3716e0:	00001020 	.word	0x00001020
  3716e4:	00003280 	.word	0x00003280
  3716e8:	00001e88 	.word	0x00001e88
