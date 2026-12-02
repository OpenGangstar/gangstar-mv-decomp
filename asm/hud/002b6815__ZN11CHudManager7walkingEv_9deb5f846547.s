/* _ZN11CHudManager7walkingEv
 * CHudManager::walking()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47666
 * Address: 0x002b6815  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47666
 * Status: analysis listing
 */

002b6814 <_ZN11CHudManager7walkingEv>:
  2b6814:	b570      	push	{r4, r5, r6, lr}
  2b6816:	1c04      	adds	r4, r0, #0
  2b6818:	6840      	ldr	r0, [r0, #4]
  2b681a:	2800      	cmp	r0, #0
  2b681c:	d010      	beq.n	2b6840 <_ZN11CHudManager7walkingEv+0x2c>
  2b681e:	6803      	ldr	r3, [r0, #0]
  2b6820:	689b      	ldr	r3, [r3, #8]
  2b6822:	4798      	blx	r3
  2b6824:	1c05      	adds	r5, r0, #0
  2b6826:	6860      	ldr	r0, [r4, #4]
  2b6828:	6803      	ldr	r3, [r0, #0]
  2b682a:	685b      	ldr	r3, [r3, #4]
  2b682c:	4798      	blx	r3
  2b682e:	68a3      	ldr	r3, [r4, #8]
  2b6830:	6aa0      	ldr	r0, [r4, #40]
  2b6832:	2102      	movs	r1, #2
  2b6834:	6063      	str	r3, [r4, #4]
  2b6836:	f001 fde3 	bl	2b8400 <_ZN11AnalogStick10switchModeENS_4ModeE>
  2b683a:	2d00      	cmp	r5, #0
  2b683c:	d106      	bne.n	2b684c <_ZN11CHudManager7walkingEv+0x38>
  2b683e:	bd70      	pop	{r4, r5, r6, pc}
  2b6840:	68a3      	ldr	r3, [r4, #8]
  2b6842:	6aa0      	ldr	r0, [r4, #40]
  2b6844:	2102      	movs	r1, #2
  2b6846:	6063      	str	r3, [r4, #4]
  2b6848:	f001 fdda 	bl	2b8400 <_ZN11AnalogStick10switchModeENS_4ModeE>
  2b684c:	6860      	ldr	r0, [r4, #4]
  2b684e:	6803      	ldr	r3, [r0, #0]
  2b6850:	681b      	ldr	r3, [r3, #0]
  2b6852:	4798      	blx	r3
  2b6854:	e7f3      	b.n	2b683e <_ZN11CHudManager7walkingEv+0x2a>
