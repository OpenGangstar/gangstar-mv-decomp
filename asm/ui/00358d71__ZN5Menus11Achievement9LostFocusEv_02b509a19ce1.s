/* _ZN5Menus11Achievement9LostFocusEv
 * Menus::Achievement::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47781
 * Address: 0x00358d71  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47781
 * Status: analysis listing
 */

00358d70 <_ZN5Menus11Achievement9LostFocusEv>:
  358d70:	b510      	push	{r4, lr}
  358d72:	f7ff fec9 	bl	358b08 <_ZN9MenuState9LostFocusEv>
  358d76:	f7fd f8b1 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358d7a:	23f6      	movs	r3, #246
  358d7c:	005b      	lsls	r3, r3, #1
  358d7e:	58c2      	ldr	r2, [r0, r3]
  358d80:	2300      	movs	r3, #0
  358d82:	2a0a      	cmp	r2, #10
  358d84:	dd03      	ble.n	358d8e <_ZN5Menus11Achievement9LostFocusEv+0x1e>
  358d86:	23f4      	movs	r3, #244
  358d88:	005b      	lsls	r3, r3, #1
  358d8a:	58c3      	ldr	r3, [r0, r3]
  358d8c:	6a9b      	ldr	r3, [r3, #40]
  358d8e:	1c18      	adds	r0, r3, #0
  358d90:	2100      	movs	r1, #0
  358d92:	f005 f94d 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  358d96:	bd10      	pop	{r4, pc}
