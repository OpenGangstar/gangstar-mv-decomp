/* _ZN5Menus18OptionGameSettings9LostFocusEv
 * Menus::OptionGameSettings::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46702
 * Address: 0x00359169  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46702
 * Status: analysis listing
 */

00359168 <_ZN5Menus18OptionGameSettings9LostFocusEv>:
  359168:	b510      	push	{r4, lr}
  35916a:	f7ff fd9d 	bl	358ca8 <_ZN5Menus10InGameMenu9LostFocusEv>
  35916e:	f7fc feb5 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  359172:	2100      	movs	r1, #0
  359174:	1c04      	adds	r4, r0, #0
  359176:	f7fb fbd7 	bl	354928 <_ZN11MenuManager17allowCheatsUnlockEb>
  35917a:	23f6      	movs	r3, #246
  35917c:	005b      	lsls	r3, r3, #1
  35917e:	58e3      	ldr	r3, [r4, r3]
  359180:	2000      	movs	r0, #0
  359182:	2b12      	cmp	r3, #18
  359184:	dd03      	ble.n	35918e <_ZN5Menus18OptionGameSettings9LostFocusEv+0x26>
  359186:	23f4      	movs	r3, #244
  359188:	005b      	lsls	r3, r3, #1
  35918a:	58e3      	ldr	r3, [r4, r3]
  35918c:	6c98      	ldr	r0, [r3, #72]
  35918e:	2100      	movs	r1, #0
  359190:	f004 ff4e 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  359194:	23f6      	movs	r3, #246
  359196:	005b      	lsls	r3, r3, #1
  359198:	58e3      	ldr	r3, [r4, r3]
  35919a:	2000      	movs	r0, #0
  35919c:	2b1c      	cmp	r3, #28
  35919e:	dd03      	ble.n	3591a8 <_ZN5Menus18OptionGameSettings9LostFocusEv+0x40>
  3591a0:	23f4      	movs	r3, #244
  3591a2:	005b      	lsls	r3, r3, #1
  3591a4:	58e3      	ldr	r3, [r4, r3]
  3591a6:	6f18      	ldr	r0, [r3, #112]
  3591a8:	2100      	movs	r1, #0
  3591aa:	f004 ff41 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  3591ae:	bd10      	pop	{r4, pc}
