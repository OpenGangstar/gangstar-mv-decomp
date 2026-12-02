/* _ZN5Menus18OptionGameSettings8GotFocusEv
 * Menus::OptionGameSettings::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72418
 * Address: 0x0035aa45  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72418
 * Status: analysis listing
 */

0035aa44 <_ZN5Menus18OptionGameSettings8GotFocusEv>:
  35aa44:	b570      	push	{r4, r5, r6, lr}
  35aa46:	1c05      	adds	r5, r0, #0
  35aa48:	f7ff ffa6 	bl	35a998 <_ZN5Menus7Options8GotFocusEv>
  35aa4c:	f7fb fa46 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35aa50:	2101      	movs	r1, #1
  35aa52:	1c04      	adds	r4, r0, #0
  35aa54:	f7f9 ff68 	bl	354928 <_ZN11MenuManager17allowCheatsUnlockEb>
  35aa58:	23f6      	movs	r3, #246
  35aa5a:	005b      	lsls	r3, r3, #1
  35aa5c:	58e3      	ldr	r3, [r4, r3]
  35aa5e:	2000      	movs	r0, #0
  35aa60:	2b01      	cmp	r3, #1
  35aa62:	dd03      	ble.n	35aa6c <_ZN5Menus18OptionGameSettings8GotFocusEv+0x28>
  35aa64:	23f4      	movs	r3, #244
  35aa66:	005b      	lsls	r3, r3, #1
  35aa68:	58e3      	ldr	r3, [r4, r3]
  35aa6a:	6858      	ldr	r0, [r3, #4]
  35aa6c:	2103      	movs	r1, #3
  35aa6e:	2201      	movs	r2, #1
  35aa70:	f007 fa38 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  35aa74:	23f6      	movs	r3, #246
  35aa76:	005b      	lsls	r3, r3, #1
  35aa78:	58e3      	ldr	r3, [r4, r3]
  35aa7a:	2600      	movs	r6, #0
  35aa7c:	2b12      	cmp	r3, #18
  35aa7e:	dd03      	ble.n	35aa88 <_ZN5Menus18OptionGameSettings8GotFocusEv+0x44>
  35aa80:	23f4      	movs	r3, #244
  35aa82:	005b      	lsls	r3, r3, #1
  35aa84:	58e3      	ldr	r3, [r4, r3]
  35aa86:	6c9e      	ldr	r6, [r3, #72]
  35aa88:	1c30      	adds	r0, r6, #0
  35aa8a:	1c29      	adds	r1, r5, #0
  35aa8c:	f003 fad0 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35aa90:	f740 f990 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  35aa94:	2800      	cmp	r0, #0
  35aa96:	d113      	bne.n	35aac0 <_ZN5Menus18OptionGameSettings8GotFocusEv+0x7c>
  35aa98:	1c30      	adds	r0, r6, #0
  35aa9a:	2301      	movs	r3, #1
  35aa9c:	2102      	movs	r1, #2
  35aa9e:	2200      	movs	r2, #0
  35aaa0:	f003 fb14 	bl	35e0cc <_ZN7Widgets6Arrows12SetPageCountEiib>
  35aaa4:	23f6      	movs	r3, #246
  35aaa6:	005b      	lsls	r3, r3, #1
  35aaa8:	58e3      	ldr	r3, [r4, r3]
  35aaaa:	2000      	movs	r0, #0
  35aaac:	2b1c      	cmp	r3, #28
  35aaae:	dd03      	ble.n	35aab8 <_ZN5Menus18OptionGameSettings8GotFocusEv+0x74>
  35aab0:	23f4      	movs	r3, #244
  35aab2:	005b      	lsls	r3, r3, #1
  35aab4:	58e3      	ldr	r3, [r4, r3]
  35aab6:	6f18      	ldr	r0, [r3, #112]
  35aab8:	1c29      	adds	r1, r5, #0
  35aaba:	f003 fab9 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35aabe:	bd70      	pop	{r4, r5, r6, pc}
  35aac0:	1c20      	adds	r0, r4, #0
  35aac2:	f7f9 ff1d 	bl	354900 <_ZNK11MenuManager17areCheatsUnlockedEv>
  35aac6:	e7e7      	b.n	35aa98 <_ZN5Menus18OptionGameSettings8GotFocusEv+0x54>
