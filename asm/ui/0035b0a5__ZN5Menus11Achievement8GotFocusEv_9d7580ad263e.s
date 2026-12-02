/* _ZN5Menus11Achievement8GotFocusEv
 * Menus::Achievement::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68963
 * Address: 0x0035b0a5  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68963
 * Status: analysis listing
 */

0035b0a4 <_ZN5Menus11Achievement8GotFocusEv>:
  35b0a4:	b510      	push	{r4, lr}
  35b0a6:	1c04      	adds	r4, r0, #0
  35b0a8:	f7ff fa30 	bl	35a50c <_ZN9MenuState8GotFocusEv>
  35b0ac:	f7fa ff16 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b0b0:	23f6      	movs	r3, #246
  35b0b2:	005b      	lsls	r3, r3, #1
  35b0b4:	58c2      	ldr	r2, [r0, r3]
  35b0b6:	2300      	movs	r3, #0
  35b0b8:	2a0a      	cmp	r2, #10
  35b0ba:	dd03      	ble.n	35b0c4 <_ZN5Menus11Achievement8GotFocusEv+0x20>
  35b0bc:	23f4      	movs	r3, #244
  35b0be:	005b      	lsls	r3, r3, #1
  35b0c0:	58c3      	ldr	r3, [r0, r3]
  35b0c2:	6a9b      	ldr	r3, [r3, #40]
  35b0c4:	1c18      	adds	r0, r3, #0
  35b0c6:	1c21      	adds	r1, r4, #0
  35b0c8:	f002 ffb2 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35b0cc:	bd10      	pop	{r4, pc}
