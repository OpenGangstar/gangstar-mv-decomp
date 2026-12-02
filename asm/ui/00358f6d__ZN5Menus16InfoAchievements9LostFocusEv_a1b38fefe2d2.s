/* _ZN5Menus16InfoAchievements9LostFocusEv
 * Menus::InfoAchievements::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59511
 * Address: 0x00358f6d  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59511
 * Status: analysis listing
 */

00358f6c <_ZN5Menus16InfoAchievements9LostFocusEv>:
  358f6c:	b510      	push	{r4, lr}
  358f6e:	1c04      	adds	r4, r0, #0
  358f70:	f7fc ffb4 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358f74:	23f6      	movs	r3, #246
  358f76:	005b      	lsls	r3, r3, #1
  358f78:	58c2      	ldr	r2, [r0, r3]
  358f7a:	2300      	movs	r3, #0
  358f7c:	2a0f      	cmp	r2, #15
  358f7e:	dd03      	ble.n	358f88 <_ZN5Menus16InfoAchievements9LostFocusEv+0x1c>
  358f80:	23f4      	movs	r3, #244
  358f82:	005b      	lsls	r3, r3, #1
  358f84:	58c3      	ldr	r3, [r0, r3]
  358f86:	6bdb      	ldr	r3, [r3, #60]
  358f88:	1c18      	adds	r0, r3, #0
  358f8a:	2100      	movs	r1, #0
  358f8c:	f007 fe28 	bl	360be0 <_ZN7Widgets5Title7SetIconEPKc>
  358f90:	1c20      	adds	r0, r4, #0
  358f92:	f7ff fe89 	bl	358ca8 <_ZN5Menus10InGameMenu9LostFocusEv>
  358f96:	f7fc ffa1 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358f9a:	23f6      	movs	r3, #246
  358f9c:	005b      	lsls	r3, r3, #1
  358f9e:	58c2      	ldr	r2, [r0, r3]
  358fa0:	2300      	movs	r3, #0
  358fa2:	2a12      	cmp	r2, #18
  358fa4:	dd03      	ble.n	358fae <_ZN5Menus16InfoAchievements9LostFocusEv+0x42>
  358fa6:	23f4      	movs	r3, #244
  358fa8:	005b      	lsls	r3, r3, #1
  358faa:	58c3      	ldr	r3, [r0, r3]
  358fac:	6c9b      	ldr	r3, [r3, #72]
  358fae:	1c18      	adds	r0, r3, #0
  358fb0:	2100      	movs	r1, #0
  358fb2:	f005 f83d 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  358fb6:	bd10      	pop	{r4, pc}
