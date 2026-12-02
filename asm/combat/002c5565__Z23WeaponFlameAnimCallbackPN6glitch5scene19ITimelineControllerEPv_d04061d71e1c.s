/* _Z23WeaponFlameAnimCallbackPN6glitch5scene19ITimelineControllerEPv
 * WeaponFlameAnimCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68318
 * Address: 0x002c5565  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponFlameAnimCallback
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68318
 * Status: analysis listing
 */

002c5564 <_Z23WeaponFlameAnimCallbackPN6glitch5scene19ITimelineControllerEPv>:
  2c5564:	b510      	push	{r4, lr}
  2c5566:	1c08      	adds	r0, r1, #0
  2c5568:	1c0c      	adds	r4, r1, #0
  2c556a:	f7ff ffe3 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2c556e:	2801      	cmp	r0, #1
  2c5570:	d000      	beq.n	2c5574 <_Z23WeaponFlameAnimCallbackPN6glitch5scene19ITimelineControllerEPv+0x10>
  2c5572:	bd10      	pop	{r4, pc}
  2c5574:	1c20      	adds	r0, r4, #0
  2c5576:	2100      	movs	r1, #0
  2c5578:	f7ff fff2 	bl	2c5560 <_ZN6Weapon7setClipEi>
  2c557c:	e7f9      	b.n	2c5572 <_Z23WeaponFlameAnimCallbackPN6glitch5scene19ITimelineControllerEPv+0xe>
