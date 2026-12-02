/* _ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE
 * DebugConsole::onKeyboardEvent(glitch::SEvent::SKeyInput)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63388
 * Address: 0x003715c9  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63388
 * Status: analysis listing
 */

003715c8 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE>:
  3715c8:	b570      	push	{r4, r5, r6, lr}
  3715ca:	b084      	sub	sp, #16
  3715cc:	ac01      	add	r4, sp, #4
  3715ce:	9101      	str	r1, [sp, #4]
  3715d0:	60a3      	str	r3, [r4, #8]
  3715d2:	1c11      	adds	r1, r2, #0
  3715d4:	6062      	str	r2, [r4, #4]
  3715d6:	7a22      	ldrb	r2, [r4, #8]
  3715d8:	4d25      	ldr	r5, [pc, #148]	(371670 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0xa8>)
  3715da:	2301      	movs	r3, #1
  3715dc:	4053      	eors	r3, r2
  3715de:	061b      	lsls	r3, r3, #24
  3715e0:	447d      	add	r5, pc
  3715e2:	0e1b      	lsrs	r3, r3, #24
  3715e4:	2909      	cmp	r1, #9
  3715e6:	d027      	beq.n	371638 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0x70>
  3715e8:	2909      	cmp	r1, #9
  3715ea:	da1d      	bge.n	371628 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0x60>
  3715ec:	4b21      	ldr	r3, [pc, #132]	(371674 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0xac>)
  3715ee:	58eb      	ldr	r3, [r5, r3]
  3715f0:	681a      	ldr	r2, [r3, #0]
  3715f2:	2a00      	cmp	r2, #0
  3715f4:	dd38      	ble.n	371668 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0xa0>
  3715f6:	4b20      	ldr	r3, [pc, #128]	(371678 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0xb0>)
  3715f8:	58ed      	ldr	r5, [r5, r3]
  3715fa:	682b      	ldr	r3, [r5, #0]
  3715fc:	6869      	ldr	r1, [r5, #4]
  3715fe:	1ac9      	subs	r1, r1, r3
  371600:	1089      	asrs	r1, r1, #2
  371602:	428a      	cmp	r2, r1
  371604:	d208      	bcs.n	371618 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0x50>
  371606:	0092      	lsls	r2, r2, #2
  371608:	58d0      	ldr	r0, [r2, r3]
  37160a:	9901      	ldr	r1, [sp, #4]
  37160c:	6862      	ldr	r2, [r4, #4]
  37160e:	6803      	ldr	r3, [r0, #0]
  371610:	68de      	ldr	r6, [r3, #12]
  371612:	68a3      	ldr	r3, [r4, #8]
  371614:	47b0      	blx	r6
  371616:	682b      	ldr	r3, [r5, #0]
  371618:	6818      	ldr	r0, [r3, #0]
  37161a:	9901      	ldr	r1, [sp, #4]
  37161c:	6862      	ldr	r2, [r4, #4]
  37161e:	6803      	ldr	r3, [r0, #0]
  371620:	68dd      	ldr	r5, [r3, #12]
  371622:	68a3      	ldr	r3, [r4, #8]
  371624:	47a8      	blx	r5
  371626:	e005      	b.n	371634 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0x6c>
  371628:	1c0a      	adds	r2, r1, #0
  37162a:	3a71      	subs	r2, #113
  37162c:	2a0a      	cmp	r2, #10
  37162e:	d8dd      	bhi.n	3715ec <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0x24>
  371630:	2b00      	cmp	r3, #0
  371632:	d115      	bne.n	371660 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0x98>
  371634:	b004      	add	sp, #16
  371636:	bd70      	pop	{r4, r5, r6, pc}
  371638:	2b00      	cmp	r3, #0
  37163a:	d0fb      	beq.n	371634 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0x6c>
  37163c:	4b0d      	ldr	r3, [pc, #52]	(371674 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0xac>)
  37163e:	58eb      	ldr	r3, [r5, r3]
  371640:	681b      	ldr	r3, [r3, #0]
  371642:	2b00      	cmp	r3, #0
  371644:	dd08      	ble.n	371658 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0x90>
  371646:	4a0c      	ldr	r2, [pc, #48]	(371678 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0xb0>)
  371648:	58a9      	ldr	r1, [r5, r2]
  37164a:	680a      	ldr	r2, [r1, #0]
  37164c:	009b      	lsls	r3, r3, #2
  37164e:	5898      	ldr	r0, [r3, r2]
  371650:	6803      	ldr	r3, [r0, #0]
  371652:	689b      	ldr	r3, [r3, #8]
  371654:	4798      	blx	r3
  371656:	e7ed      	b.n	371634 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0x6c>
  371658:	4a07      	ldr	r2, [pc, #28]	(371678 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0xb0>)
  37165a:	58aa      	ldr	r2, [r5, r2]
  37165c:	6812      	ldr	r2, [r2, #0]
  37165e:	e7f5      	b.n	37164c <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0x84>
  371660:	3970      	subs	r1, #112
  371662:	f7ff ff89 	bl	371578 <_ZN12DebugConsole15activateProfileEi>
  371666:	e7e5      	b.n	371634 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0x6c>
  371668:	4b03      	ldr	r3, [pc, #12]	(371678 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0xb0>)
  37166a:	58eb      	ldr	r3, [r5, r3]
  37166c:	681b      	ldr	r3, [r3, #0]
  37166e:	e7d3      	b.n	371618 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE+0x50>
  371670:	003025a4 	.word	0x003025a4
  371674:	00003280 	.word	0x00003280
  371678:	00001e88 	.word	0x00001e88
