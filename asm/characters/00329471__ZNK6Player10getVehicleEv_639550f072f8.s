/* _ZNK6Player10getVehicleEv
 * Player::getVehicle() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61546
 * Address: 0x00329471  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61546
 * Status: analysis listing
 */

00329470 <_ZNK6Player10getVehicleEv>:
  329470:	b510      	push	{r4, lr}
  329472:	1c04      	adds	r4, r0, #0
  329474:	f7df fc88 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  329478:	f7dd fc6e 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  32947c:	2800      	cmp	r0, #0
  32947e:	d006      	beq.n	32948e <_ZNK6Player10getVehicleEv+0x1e>
  329480:	4b08      	ldr	r3, [pc, #32]	(3294a4 <_ZNK6Player10getVehicleEv+0x34>)
  329482:	5ce2      	ldrb	r2, [r4, r3]
  329484:	2301      	movs	r3, #1
  329486:	4053      	eors	r3, r2
  329488:	061b      	lsls	r3, r3, #24
  32948a:	2b00      	cmp	r3, #0
  32948c:	d102      	bne.n	329494 <_ZNK6Player10getVehicleEv+0x24>
  32948e:	4b06      	ldr	r3, [pc, #24]	(3294a8 <_ZNK6Player10getVehicleEv+0x38>)
  329490:	58e0      	ldr	r0, [r4, r3]
  329492:	bd10      	pop	{r4, pc}
  329494:	f7df fc78 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  329498:	f7dd fc58 	bl	306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  32949c:	2800      	cmp	r0, #0
  32949e:	d1f6      	bne.n	32948e <_ZNK6Player10getVehicleEv+0x1e>
  3294a0:	e7f7      	b.n	329492 <_ZNK6Player10getVehicleEv+0x22>
  3294a2:	46c0      	nop			(mov r8, r8)
  3294a4:	00000714 	.word	0x00000714
  3294a8:	0000055c 	.word	0x0000055c
