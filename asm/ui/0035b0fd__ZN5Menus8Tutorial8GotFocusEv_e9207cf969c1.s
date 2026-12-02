/* _ZN5Menus8Tutorial8GotFocusEv
 * Menus::Tutorial::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54137
 * Address: 0x0035b0fd  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54137
 * Status: analysis listing
 */

0035b0fc <_ZN5Menus8Tutorial8GotFocusEv>:
  35b0fc:	b510      	push	{r4, lr}
  35b0fe:	1c04      	adds	r4, r0, #0
  35b100:	f7ff fa04 	bl	35a50c <_ZN9MenuState8GotFocusEv>
  35b104:	f7fa feea 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b108:	23f6      	movs	r3, #246
  35b10a:	005b      	lsls	r3, r3, #1
  35b10c:	58c2      	ldr	r2, [r0, r3]
  35b10e:	2300      	movs	r3, #0
  35b110:	2a17      	cmp	r2, #23
  35b112:	dd03      	ble.n	35b11c <_ZN5Menus8Tutorial8GotFocusEv+0x20>
  35b114:	23f4      	movs	r3, #244
  35b116:	005b      	lsls	r3, r3, #1
  35b118:	58c3      	ldr	r3, [r0, r3]
  35b11a:	6ddb      	ldr	r3, [r3, #92]
  35b11c:	1c18      	adds	r0, r3, #0
  35b11e:	1c21      	adds	r1, r4, #0
  35b120:	f002 ff86 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35b124:	bd10      	pop	{r4, pc}
