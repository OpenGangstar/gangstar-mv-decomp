/* _ZN5Menus14OptionLanguage8GotFocusEv
 * Menus::OptionLanguage::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47059
 * Address: 0x0035aac9  Size: 0x46
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47059
 * Status: analysis listing
 */

0035aac8 <_ZN5Menus14OptionLanguage8GotFocusEv>:
  35aac8:	b570      	push	{r4, r5, r6, lr}
  35aaca:	1c05      	adds	r5, r0, #0
  35aacc:	f7ff ff64 	bl	35a998 <_ZN5Menus7Options8GotFocusEv>
  35aad0:	f7fb fa04 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35aad4:	23f6      	movs	r3, #246
  35aad6:	005b      	lsls	r3, r3, #1
  35aad8:	58c3      	ldr	r3, [r0, r3]
  35aada:	1c04      	adds	r4, r0, #0
  35aadc:	2000      	movs	r0, #0
  35aade:	2b01      	cmp	r3, #1
  35aae0:	dd03      	ble.n	35aaea <_ZN5Menus14OptionLanguage8GotFocusEv+0x22>
  35aae2:	23f4      	movs	r3, #244
  35aae4:	005b      	lsls	r3, r3, #1
  35aae6:	58e3      	ldr	r3, [r4, r3]
  35aae8:	6858      	ldr	r0, [r3, #4]
  35aaea:	2102      	movs	r1, #2
  35aaec:	2201      	movs	r2, #1
  35aaee:	f007 f9f9 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  35aaf2:	23f6      	movs	r3, #246
  35aaf4:	005b      	lsls	r3, r3, #1
  35aaf6:	58e3      	ldr	r3, [r4, r3]
  35aaf8:	2000      	movs	r0, #0
  35aafa:	2b09      	cmp	r3, #9
  35aafc:	dd03      	ble.n	35ab06 <_ZN5Menus14OptionLanguage8GotFocusEv+0x3e>
  35aafe:	23f4      	movs	r3, #244
  35ab00:	005b      	lsls	r3, r3, #1
  35ab02:	58e3      	ldr	r3, [r4, r3]
  35ab04:	6a58      	ldr	r0, [r3, #36]
  35ab06:	1c29      	adds	r1, r5, #0
  35ab08:	f003 fa92 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35ab0c:	bd70      	pop	{r4, r5, r6, pc}
