/* _ZN5Menus17ServiceCorruption9LostFocusEv
 * Menus::ServiceCorruption::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62025
 * Address: 0x00358cf9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62025
 * Status: analysis listing
 */

00358cf8 <_ZN5Menus17ServiceCorruption9LostFocusEv>:
  358cf8:	b510      	push	{r4, lr}
  358cfa:	f7ff ffd5 	bl	358ca8 <_ZN5Menus10InGameMenu9LostFocusEv>
  358cfe:	f7fd f8ed 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358d02:	23f6      	movs	r3, #246
  358d04:	005b      	lsls	r3, r3, #1
  358d06:	58c2      	ldr	r2, [r0, r3]
  358d08:	2300      	movs	r3, #0
  358d0a:	2a05      	cmp	r2, #5
  358d0c:	dd03      	ble.n	358d16 <_ZN5Menus17ServiceCorruption9LostFocusEv+0x1e>
  358d0e:	23f4      	movs	r3, #244
  358d10:	005b      	lsls	r3, r3, #1
  358d12:	58c3      	ldr	r3, [r0, r3]
  358d14:	695b      	ldr	r3, [r3, #20]
  358d16:	1c18      	adds	r0, r3, #0
  358d18:	2100      	movs	r1, #0
  358d1a:	f005 f989 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  358d1e:	bd10      	pop	{r4, pc}
