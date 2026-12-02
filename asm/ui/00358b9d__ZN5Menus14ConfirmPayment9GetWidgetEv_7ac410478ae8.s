/* _ZN5Menus14ConfirmPayment9GetWidgetEv
 * Menus::ConfirmPayment::GetWidget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64318
 * Address: 0x00358b9d  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64318
 * Status: analysis listing
 */

00358b9c <_ZN5Menus14ConfirmPayment9GetWidgetEv>:
  358b9c:	b510      	push	{r4, lr}
  358b9e:	f7fd f99d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358ba2:	23f6      	movs	r3, #246
  358ba4:	005b      	lsls	r3, r3, #1
  358ba6:	58c2      	ldr	r2, [r0, r3]
  358ba8:	2300      	movs	r3, #0
  358baa:	2a1e      	cmp	r2, #30
  358bac:	dd03      	ble.n	358bb6 <_ZN5Menus14ConfirmPayment9GetWidgetEv+0x1a>
  358bae:	23f4      	movs	r3, #244
  358bb0:	005b      	lsls	r3, r3, #1
  358bb2:	58c3      	ldr	r3, [r0, r3]
  358bb4:	6f9b      	ldr	r3, [r3, #120]
  358bb6:	1c18      	adds	r0, r3, #0
  358bb8:	bd10      	pop	{r4, pc}
