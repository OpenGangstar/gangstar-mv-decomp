/* _ZN6Player14isInSnipingHUDEv
 * Player::isInSnipingHUD()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55253
 * Address: 0x003283f5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55253
 * Status: analysis listing
 */

003283f4 <_ZN6Player14isInSnipingHUDEv>:
  3283f4:	b510      	push	{r4, lr}
  3283f6:	4b08      	ldr	r3, [pc, #32]	(328418 <_ZN6Player14isInSnipingHUDEv+0x24>)
  3283f8:	4a08      	ldr	r2, [pc, #32]	(32841c <_ZN6Player14isInSnipingHUDEv+0x28>)
  3283fa:	447b      	add	r3, pc
  3283fc:	589b      	ldr	r3, [r3, r2]
  3283fe:	681c      	ldr	r4, [r3, #0]
  328400:	1c20      	adds	r0, r4, #0
  328402:	f78d fa0b 	bl	2b581c <_ZNK11CHudManager13isInSniperHudEv>
  328406:	1c03      	adds	r3, r0, #0
  328408:	2001      	movs	r0, #1
  32840a:	2b00      	cmp	r3, #0
  32840c:	d102      	bne.n	328414 <_ZN6Player14isInSnipingHUDEv+0x20>
  32840e:	1c20      	adds	r0, r4, #0
  328410:	f78d fa0a 	bl	2b5828 <_ZNK11CHudManager13isInCameraHudEv>
  328414:	bd10      	pop	{r4, pc}
  328416:	46c0      	nop			(mov r8, r8)
  328418:	0034b78a 	.word	0x0034b78a
  32841c:	000034a4 	.word	0x000034a4
