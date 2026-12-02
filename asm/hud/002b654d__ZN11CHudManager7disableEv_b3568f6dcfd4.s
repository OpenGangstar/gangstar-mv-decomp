/* _ZN11CHudManager7disableEv
 * CHudManager::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60114
 * Address: 0x002b654d  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60114
 * Status: analysis listing
 */

002b654c <_ZN11CHudManager7disableEv>:
  2b654c:	b510      	push	{r4, lr}
  2b654e:	1c04      	adds	r4, r0, #0
  2b6550:	f7ff ff66 	bl	2b6420 <_ZN11CHudManager23unregDrawableComponentsEv>
  2b6554:	1c20      	adds	r0, r4, #0
  2b6556:	f7ff feb7 	bl	2b62c8 <_ZN11CHudManager24unregUpdatableComponentsEv>
  2b655a:	239c      	movs	r3, #156
  2b655c:	58e2      	ldr	r2, [r4, r3]
  2b655e:	2100      	movs	r1, #0
  2b6560:	6651      	str	r1, [r2, #100]
  2b6562:	58e0      	ldr	r0, [r4, r3]
  2b6564:	2800      	cmp	r0, #0
  2b6566:	d001      	beq.n	2b656c <_ZN11CHudManager7disableEv+0x20>
  2b6568:	f005 fb6c 	bl	2bbc44 <_ZN7MiniMap27deregisterAllForMapTrackingEv>
  2b656c:	bd10      	pop	{r4, pc}
