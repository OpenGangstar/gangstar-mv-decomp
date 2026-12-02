/* _ZN5Menus17ServiceWeaponShop9LostFocusEv
 * Menus::ServiceWeaponShop::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64930
 * Address: 0x00358d49  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64930
 * Status: analysis listing
 */

00358d48 <_ZN5Menus17ServiceWeaponShop9LostFocusEv>:
  358d48:	b510      	push	{r4, lr}
  358d4a:	f7ff ffad 	bl	358ca8 <_ZN5Menus10InGameMenu9LostFocusEv>
  358d4e:	f7fd f8c5 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358d52:	23f6      	movs	r3, #246
  358d54:	005b      	lsls	r3, r3, #1
  358d56:	58c2      	ldr	r2, [r0, r3]
  358d58:	2300      	movs	r3, #0
  358d5a:	2a12      	cmp	r2, #18
  358d5c:	dd03      	ble.n	358d66 <_ZN5Menus17ServiceWeaponShop9LostFocusEv+0x1e>
  358d5e:	23f4      	movs	r3, #244
  358d60:	005b      	lsls	r3, r3, #1
  358d62:	58c3      	ldr	r3, [r0, r3]
  358d64:	6c9b      	ldr	r3, [r3, #72]
  358d66:	1c18      	adds	r0, r3, #0
  358d68:	2100      	movs	r1, #0
  358d6a:	f005 f961 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  358d6e:	bd10      	pop	{r4, pc}
