/* _ZN5Menus15ServiceMissions9LostFocusEv
 * Menus::ServiceMissions::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50393
 * Address: 0x00358c81  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50393
 * Status: analysis listing
 */

00358c80 <_ZN5Menus15ServiceMissions9LostFocusEv>:
  358c80:	b510      	push	{r4, lr}
  358c82:	f7ff ff41 	bl	358b08 <_ZN9MenuState9LostFocusEv>
  358c86:	f7fd f929 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358c8a:	23f6      	movs	r3, #246
  358c8c:	005b      	lsls	r3, r3, #1
  358c8e:	58c2      	ldr	r2, [r0, r3]
  358c90:	2300      	movs	r3, #0
  358c92:	2a12      	cmp	r2, #18
  358c94:	dd03      	ble.n	358c9e <_ZN5Menus15ServiceMissions9LostFocusEv+0x1e>
  358c96:	23f4      	movs	r3, #244
  358c98:	005b      	lsls	r3, r3, #1
  358c9a:	58c3      	ldr	r3, [r0, r3]
  358c9c:	6c9b      	ldr	r3, [r3, #72]
  358c9e:	1c18      	adds	r0, r3, #0
  358ca0:	2100      	movs	r1, #0
  358ca2:	f005 f9c5 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  358ca6:	bd10      	pop	{r4, pc}
