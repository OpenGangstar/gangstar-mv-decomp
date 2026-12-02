/* _ZN5Menus6Dialog9LostFocusEv
 * Menus::Dialog::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51055
 * Address: 0x00358c69  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51055
 * Status: analysis listing
 */

00358c68 <_ZN5Menus6Dialog9LostFocusEv>:
  358c68:	b510      	push	{r4, lr}
  358c6a:	1c04      	adds	r4, r0, #0
  358c6c:	f7ff ff4c 	bl	358b08 <_ZN9MenuState9LostFocusEv>
  358c70:	6823      	ldr	r3, [r4, #0]
  358c72:	1c20      	adds	r0, r4, #0
  358c74:	6c5b      	ldr	r3, [r3, #68]
  358c76:	4798      	blx	r3
  358c78:	2100      	movs	r1, #0
  358c7a:	f005 f9d9 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  358c7e:	bd10      	pop	{r4, pc}
