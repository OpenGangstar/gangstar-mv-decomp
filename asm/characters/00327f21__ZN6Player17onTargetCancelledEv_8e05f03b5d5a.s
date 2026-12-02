/* _ZN6Player17onTargetCancelledEv
 * Player::onTargetCancelled()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53273
 * Address: 0x00327f21  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53273
 * Status: analysis listing
 */

00327f20 <_ZN6Player17onTargetCancelledEv>:
  327f20:	b570      	push	{r4, r5, r6, lr}
  327f22:	6803      	ldr	r3, [r0, #0]
  327f24:	4c06      	ldr	r4, [pc, #24]	(327f40 <_ZN6Player17onTargetCancelledEv+0x20>)
  327f26:	1c05      	adds	r5, r0, #0
  327f28:	6a1b      	ldr	r3, [r3, #32]
  327f2a:	4798      	blx	r3
  327f2c:	4b05      	ldr	r3, [pc, #20]	(327f44 <_ZN6Player17onTargetCancelledEv+0x24>)
  327f2e:	447c      	add	r4, pc
  327f30:	58e3      	ldr	r3, [r4, r3]
  327f32:	6818      	ldr	r0, [r3, #0]
  327f34:	f78d fc7e 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  327f38:	1c28      	adds	r0, r5, #0
  327f3a:	f7ff fb65 	bl	327608 <_ZN6Player19stopStealingVehicleEv>
  327f3e:	bd70      	pop	{r4, r5, r6, pc}
  327f40:	0034bc56 	.word	0x0034bc56
  327f44:	000034a4 	.word	0x000034a4
