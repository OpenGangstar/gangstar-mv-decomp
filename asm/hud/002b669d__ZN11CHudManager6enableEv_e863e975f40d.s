/* _ZN11CHudManager6enableEv
 * CHudManager::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59590
 * Address: 0x002b669d  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59590
 * Status: analysis listing
 */

002b669c <_ZN11CHudManager6enableEv>:
  2b669c:	b510      	push	{r4, lr}
  2b669e:	1c04      	adds	r4, r0, #0
  2b66a0:	f7ff ff66 	bl	2b6570 <_ZN11CHudManager21regDrawableComponentsEv>
  2b66a4:	1c20      	adds	r0, r4, #0
  2b66a6:	f7ff fe65 	bl	2b6374 <_ZN11CHudManager22regUpdatableComponentsEv>
  2b66aa:	239c      	movs	r3, #156
  2b66ac:	58e0      	ldr	r0, [r4, r3]
  2b66ae:	2800      	cmp	r0, #0
  2b66b0:	d001      	beq.n	2b66b6 <_ZN11CHudManager6enableEv+0x1a>
  2b66b2:	f005 faa1 	bl	2bbbf8 <_ZN7MiniMap22cleanCarForMapTrackingEv>
  2b66b6:	bd10      	pop	{r4, pc}
