/* _ZN5Menus18OptionGameSettings7RefreshEv
 * Menus::OptionGameSettings::Refresh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67165
 * Address: 0x003591b1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67165
 * Status: analysis listing
 */

003591b0 <_ZN5Menus18OptionGameSettings7RefreshEv>:
  3591b0:	b570      	push	{r4, r5, r6, lr}
  3591b2:	f7fc fe93 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3591b6:	23f6      	movs	r3, #246
  3591b8:	005b      	lsls	r3, r3, #1
  3591ba:	58c3      	ldr	r3, [r0, r3]
  3591bc:	1c04      	adds	r4, r0, #0
  3591be:	2500      	movs	r5, #0
  3591c0:	2b12      	cmp	r3, #18
  3591c2:	dd03      	ble.n	3591cc <_ZN5Menus18OptionGameSettings7RefreshEv+0x1c>
  3591c4:	23f4      	movs	r3, #244
  3591c6:	005b      	lsls	r3, r3, #1
  3591c8:	58c3      	ldr	r3, [r0, r3]
  3591ca:	6c9d      	ldr	r5, [r3, #72]
  3591cc:	f741 fdf2 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  3591d0:	2800      	cmp	r0, #0
  3591d2:	d002      	beq.n	3591da <_ZN5Menus18OptionGameSettings7RefreshEv+0x2a>
  3591d4:	1c20      	adds	r0, r4, #0
  3591d6:	f7fb fb93 	bl	354900 <_ZNK11MenuManager17areCheatsUnlockedEv>
  3591da:	1c28      	adds	r0, r5, #0
  3591dc:	2102      	movs	r1, #2
  3591de:	2200      	movs	r2, #0
  3591e0:	2301      	movs	r3, #1
  3591e2:	f004 ff73 	bl	35e0cc <_ZN7Widgets6Arrows12SetPageCountEiib>
  3591e6:	bd70      	pop	{r4, r5, r6, pc}
