/* _ZN5Menus16BlockingTutorial8GotFocusEv
 * Menus::BlockingTutorial::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56332
 * Address: 0x0035b0d1  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56332
 * Status: analysis listing
 */

0035b0d0 <_ZN5Menus16BlockingTutorial8GotFocusEv>:
  35b0d0:	b510      	push	{r4, lr}
  35b0d2:	1c04      	adds	r4, r0, #0
  35b0d4:	f7ff fa1a 	bl	35a50c <_ZN9MenuState8GotFocusEv>
  35b0d8:	f7fa ff00 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b0dc:	23f6      	movs	r3, #246
  35b0de:	005b      	lsls	r3, r3, #1
  35b0e0:	58c2      	ldr	r2, [r0, r3]
  35b0e2:	2300      	movs	r3, #0
  35b0e4:	2a18      	cmp	r2, #24
  35b0e6:	dd03      	ble.n	35b0f0 <_ZN5Menus16BlockingTutorial8GotFocusEv+0x20>
  35b0e8:	23f4      	movs	r3, #244
  35b0ea:	005b      	lsls	r3, r3, #1
  35b0ec:	58c3      	ldr	r3, [r0, r3]
  35b0ee:	6e1b      	ldr	r3, [r3, #96]
  35b0f0:	1c18      	adds	r0, r3, #0
  35b0f2:	1c21      	adds	r1, r4, #0
  35b0f4:	f002 ff9c 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35b0f8:	bd10      	pop	{r4, pc}
