/* _ZN11CHudManager4hideEv
 * CHudManager::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69919
 * Address: 0x002b56f5  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69919
 * Status: analysis listing
 */

002b56f4 <_ZN11CHudManager4hideEv>:
  2b56f4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b56f6:	23d4      	movs	r3, #212
  2b56f8:	22d8      	movs	r2, #216
  2b56fa:	58c3      	ldr	r3, [r0, r3]
  2b56fc:	5882      	ldr	r2, [r0, r2]
  2b56fe:	1c05      	adds	r5, r0, #0
  2b5700:	1ad2      	subs	r2, r2, r3
  2b5702:	1092      	asrs	r2, r2, #2
  2b5704:	2a00      	cmp	r2, #0
  2b5706:	d00e      	beq.n	2b5726 <_ZN11CHudManager4hideEv+0x32>
  2b5708:	2400      	movs	r4, #0
  2b570a:	27d4      	movs	r7, #212
  2b570c:	26d8      	movs	r6, #216
  2b570e:	00a2      	lsls	r2, r4, #2
  2b5710:	58d0      	ldr	r0, [r2, r3]
  2b5712:	3401      	adds	r4, #1
  2b5714:	6803      	ldr	r3, [r0, #0]
  2b5716:	6a1b      	ldr	r3, [r3, #32]
  2b5718:	4798      	blx	r3
  2b571a:	59eb      	ldr	r3, [r5, r7]
  2b571c:	59aa      	ldr	r2, [r5, r6]
  2b571e:	1ad2      	subs	r2, r2, r3
  2b5720:	1092      	asrs	r2, r2, #2
  2b5722:	4294      	cmp	r4, r2
  2b5724:	d3f3      	bcc.n	2b570e <_ZN11CHudManager4hideEv+0x1a>
  2b5726:	6868      	ldr	r0, [r5, #4]
  2b5728:	6803      	ldr	r3, [r0, #0]
  2b572a:	685b      	ldr	r3, [r3, #4]
  2b572c:	4798      	blx	r3
  2b572e:	2201      	movs	r2, #1
  2b5730:	23e9      	movs	r3, #233
  2b5732:	54ea      	strb	r2, [r5, r3]
  2b5734:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
