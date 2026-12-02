/* _ZN5Menus16ServiceCarRental9LostFocusEv
 * Menus::ServiceCarRental::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63325
 * Address: 0x00358d21  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63325
 * Status: analysis listing
 */

00358d20 <_ZN5Menus16ServiceCarRental9LostFocusEv>:
  358d20:	b510      	push	{r4, lr}
  358d22:	f7ff ffc1 	bl	358ca8 <_ZN5Menus10InGameMenu9LostFocusEv>
  358d26:	f7fd f8d9 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358d2a:	23f6      	movs	r3, #246
  358d2c:	005b      	lsls	r3, r3, #1
  358d2e:	58c2      	ldr	r2, [r0, r3]
  358d30:	2300      	movs	r3, #0
  358d32:	2a12      	cmp	r2, #18
  358d34:	dd03      	ble.n	358d3e <_ZN5Menus16ServiceCarRental9LostFocusEv+0x1e>
  358d36:	23f4      	movs	r3, #244
  358d38:	005b      	lsls	r3, r3, #1
  358d3a:	58c3      	ldr	r3, [r0, r3]
  358d3c:	6c9b      	ldr	r3, [r3, #72]
  358d3e:	1c18      	adds	r0, r3, #0
  358d40:	2100      	movs	r1, #0
  358d42:	f005 f975 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  358d46:	bd10      	pop	{r4, pc}
