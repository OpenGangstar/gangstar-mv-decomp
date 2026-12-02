/* _ZN5Menus8MainMenu9LostFocusEv
 * Menus::MainMenu::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59233
 * Address: 0x00358c41  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59233
 * Status: analysis listing
 */

00358c40 <_ZN5Menus8MainMenu9LostFocusEv>:
  358c40:	b510      	push	{r4, lr}
  358c42:	f7ff ff61 	bl	358b08 <_ZN9MenuState9LostFocusEv>
  358c46:	f7fd f949 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358c4a:	23f6      	movs	r3, #246
  358c4c:	005b      	lsls	r3, r3, #1
  358c4e:	58c2      	ldr	r2, [r0, r3]
  358c50:	2300      	movs	r3, #0
  358c52:	2a00      	cmp	r2, #0
  358c54:	dd03      	ble.n	358c5e <_ZN5Menus8MainMenu9LostFocusEv+0x1e>
  358c56:	23f4      	movs	r3, #244
  358c58:	005b      	lsls	r3, r3, #1
  358c5a:	58c3      	ldr	r3, [r0, r3]
  358c5c:	681b      	ldr	r3, [r3, #0]
  358c5e:	1c18      	adds	r0, r3, #0
  358c60:	2100      	movs	r1, #0
  358c62:	f005 f9e5 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  358c66:	bd10      	pop	{r4, pc}
