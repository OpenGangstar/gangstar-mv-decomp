/* _ZN5Menus8Tutorial9LostFocusEv
 * Menus::Tutorial::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54872
 * Address: 0x00358dc1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54872
 * Status: analysis listing
 */

00358dc0 <_ZN5Menus8Tutorial9LostFocusEv>:
  358dc0:	b510      	push	{r4, lr}
  358dc2:	f7ff fea1 	bl	358b08 <_ZN9MenuState9LostFocusEv>
  358dc6:	f7fd f889 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358dca:	23f6      	movs	r3, #246
  358dcc:	005b      	lsls	r3, r3, #1
  358dce:	58c2      	ldr	r2, [r0, r3]
  358dd0:	2300      	movs	r3, #0
  358dd2:	2a17      	cmp	r2, #23
  358dd4:	dd03      	ble.n	358dde <_ZN5Menus8Tutorial9LostFocusEv+0x1e>
  358dd6:	23f4      	movs	r3, #244
  358dd8:	005b      	lsls	r3, r3, #1
  358dda:	58c3      	ldr	r3, [r0, r3]
  358ddc:	6ddb      	ldr	r3, [r3, #92]
  358dde:	1c18      	adds	r0, r3, #0
  358de0:	2100      	movs	r1, #0
  358de2:	f005 f925 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  358de6:	bd10      	pop	{r4, pc}
