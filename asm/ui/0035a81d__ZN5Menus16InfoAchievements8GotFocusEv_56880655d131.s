/* _ZN5Menus16InfoAchievements8GotFocusEv
 * Menus::InfoAchievements::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69953
 * Address: 0x0035a81d  Size: 0x5e
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69953
 * Status: analysis listing
 */

0035a81c <_ZN5Menus16InfoAchievements8GotFocusEv>:
  35a81c:	b570      	push	{r4, r5, r6, lr}
  35a81e:	1c05      	adds	r5, r0, #0
  35a820:	f7ff ff88 	bl	35a734 <_ZN5Menus5Infos8GotFocusEv>
  35a824:	f7fb fb5a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a828:	23f6      	movs	r3, #246
  35a82a:	005b      	lsls	r3, r3, #1
  35a82c:	58c3      	ldr	r3, [r0, r3]
  35a82e:	1c04      	adds	r4, r0, #0
  35a830:	2600      	movs	r6, #0
  35a832:	2b12      	cmp	r3, #18
  35a834:	dd03      	ble.n	35a83e <_ZN5Menus16InfoAchievements8GotFocusEv+0x22>
  35a836:	23f4      	movs	r3, #244
  35a838:	005b      	lsls	r3, r3, #1
  35a83a:	58c3      	ldr	r3, [r0, r3]
  35a83c:	6c9e      	ldr	r6, [r3, #72]
  35a83e:	1c30      	adds	r0, r6, #0
  35a840:	1c29      	adds	r1, r5, #0
  35a842:	f003 fbf5 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35a846:	2370      	movs	r3, #112
  35a848:	5cea      	ldrb	r2, [r5, r3]
  35a84a:	2301      	movs	r3, #1
  35a84c:	1c30      	adds	r0, r6, #0
  35a84e:	4053      	eors	r3, r2
  35a850:	061b      	lsls	r3, r3, #24
  35a852:	0e1b      	lsrs	r3, r3, #24
  35a854:	2103      	movs	r1, #3
  35a856:	2200      	movs	r2, #0
  35a858:	f003 fc38 	bl	35e0cc <_ZN7Widgets6Arrows12SetPageCountEiib>
  35a85c:	23f6      	movs	r3, #246
  35a85e:	005b      	lsls	r3, r3, #1
  35a860:	58e3      	ldr	r3, [r4, r3]
  35a862:	2000      	movs	r0, #0
  35a864:	2b01      	cmp	r3, #1
  35a866:	dd03      	ble.n	35a870 <_ZN5Menus16InfoAchievements8GotFocusEv+0x54>
  35a868:	23f4      	movs	r3, #244
  35a86a:	005b      	lsls	r3, r3, #1
  35a86c:	58e3      	ldr	r3, [r4, r3]
  35a86e:	6858      	ldr	r0, [r3, #4]
  35a870:	2100      	movs	r1, #0
  35a872:	2201      	movs	r2, #1
  35a874:	f007 fb36 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  35a878:	bd70      	pop	{r4, r5, r6, pc}
