/* _ZN20SniperControlHandler4exitEv
 * SniperControlHandler::exit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71407
 * Address: 0x002c3555  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71407
 * Status: analysis listing
 */

002c3554 <_ZN20SniperControlHandler4exitEv>:
  2c3554:	b510      	push	{r4, lr}
  2c3556:	1c04      	adds	r4, r0, #0
  2c3558:	6840      	ldr	r0, [r0, #4]
  2c355a:	f04a f923 	bl	30d7a4 <_ZNK9Character8isLockedEv>
  2c355e:	2800      	cmp	r0, #0
  2c3560:	d004      	beq.n	2c356c <_ZN20SniperControlHandler4exitEv+0x18>
  2c3562:	2100      	movs	r1, #0
  2c3564:	6860      	ldr	r0, [r4, #4]
  2c3566:	1c0a      	adds	r2, r1, #0
  2c3568:	f054 f91a 	bl	3177a0 <_ZN9Character3aimEff>
  2c356c:	bd10      	pop	{r4, pc}
