/* _ZN5Menus10InGameMenu9LostFocusEv
 * Menus::InGameMenu::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56942
 * Address: 0x00358ca9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56942
 * Status: analysis listing
 */

00358ca8 <_ZN5Menus10InGameMenu9LostFocusEv>:
  358ca8:	b510      	push	{r4, lr}
  358caa:	f7ff ff2d 	bl	358b08 <_ZN9MenuState9LostFocusEv>
  358cae:	f7fd f915 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358cb2:	23f6      	movs	r3, #246
  358cb4:	005b      	lsls	r3, r3, #1
  358cb6:	58c2      	ldr	r2, [r0, r3]
  358cb8:	2300      	movs	r3, #0
  358cba:	2a01      	cmp	r2, #1
  358cbc:	dd03      	ble.n	358cc6 <_ZN5Menus10InGameMenu9LostFocusEv+0x1e>
  358cbe:	23f4      	movs	r3, #244
  358cc0:	005b      	lsls	r3, r3, #1
  358cc2:	58c3      	ldr	r3, [r0, r3]
  358cc4:	685b      	ldr	r3, [r3, #4]
  358cc6:	1c18      	adds	r0, r3, #0
  358cc8:	2100      	movs	r1, #0
  358cca:	f005 f9b1 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  358cce:	bd10      	pop	{r4, pc}
