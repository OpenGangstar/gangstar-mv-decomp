/* _ZN11CHudManager10showSprintEv
 * CHudManager::showSprint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59437
 * Address: 0x002b66f5  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59437
 * Status: analysis listing
 */

002b66f4 <_ZN11CHudManager10showSprintEv>:
  2b66f4:	b570      	push	{r4, r5, r6, lr}
  2b66f6:	1c04      	adds	r4, r0, #0
  2b66f8:	6840      	ldr	r0, [r0, #4]
  2b66fa:	6803      	ldr	r3, [r0, #0]
  2b66fc:	68db      	ldr	r3, [r3, #12]
  2b66fe:	4798      	blx	r3
  2b6700:	2800      	cmp	r0, #0
  2b6702:	d100      	bne.n	2b6706 <_ZN11CHudManager10showSprintEv+0x12>
  2b6704:	bd70      	pop	{r4, r5, r6, pc}
  2b6706:	f7cb fe7f 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b670a:	4b0a      	ldr	r3, [pc, #40]	(2b6734 <_ZN11CHudManager10showSprintEv+0x40>)
  2b670c:	25e4      	movs	r5, #228
  2b670e:	58c3      	ldr	r3, [r0, r3]
  2b6710:	6a18      	ldr	r0, [r3, #32]
  2b6712:	6803      	ldr	r3, [r0, #0]
  2b6714:	691b      	ldr	r3, [r3, #16]
  2b6716:	4798      	blx	r3
  2b6718:	5963      	ldr	r3, [r4, r5]
  2b671a:	22fa      	movs	r2, #250
  2b671c:	0092      	lsls	r2, r2, #2
  2b671e:	189b      	adds	r3, r3, r2
  2b6720:	4298      	cmp	r0, r3
  2b6722:	d3ef      	bcc.n	2b6704 <_ZN11CHudManager10showSprintEv+0x10>
  2b6724:	6860      	ldr	r0, [r4, #4]
  2b6726:	2101      	movs	r1, #1
  2b6728:	f001 fc06 	bl	2b7f38 <_ZN11CWalkingHud10showSprintEb>
  2b672c:	2300      	movs	r3, #0
  2b672e:	5163      	str	r3, [r4, r5]
  2b6730:	e7e8      	b.n	2b6704 <_ZN11CHudManager10showSprintEv+0x10>
  2b6732:	46c0      	nop			(mov r8, r8)
  2b6734:	000179bc 	.word	0x000179bc
