/* _ZN5Menus16ServiceCarRental8GotFocusEv
 * Menus::ServiceCarRental::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60544
 * Address: 0x0035acc1  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60544
 * Status: analysis listing
 */

0035acc0 <_ZN5Menus16ServiceCarRental8GotFocusEv>:
  35acc0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35acc2:	1c05      	adds	r5, r0, #0
  35acc4:	f7ff ff7c 	bl	35abc0 <_ZN5Menus8Services8GotFocusEv>
  35acc8:	f7fb f908 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35accc:	23f6      	movs	r3, #246
  35acce:	005b      	lsls	r3, r3, #1
  35acd0:	4e1f      	ldr	r6, [pc, #124]	(35ad50 <_ZN5Menus16ServiceCarRental8GotFocusEv+0x90>)
  35acd2:	58c3      	ldr	r3, [r0, r3]
  35acd4:	1c04      	adds	r4, r0, #0
  35acd6:	447e      	add	r6, pc
  35acd8:	2000      	movs	r0, #0
  35acda:	2b03      	cmp	r3, #3
  35acdc:	dd03      	ble.n	35ace6 <_ZN5Menus16ServiceCarRental8GotFocusEv+0x26>
  35acde:	23f4      	movs	r3, #244
  35ace0:	005b      	lsls	r3, r3, #1
  35ace2:	58e3      	ldr	r3, [r4, r3]
  35ace4:	68d8      	ldr	r0, [r3, #12]
  35ace6:	1c29      	adds	r1, r5, #0
  35ace8:	f003 f9a2 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35acec:	23f6      	movs	r3, #246
  35acee:	005b      	lsls	r3, r3, #1
  35acf0:	58e3      	ldr	r3, [r4, r3]
  35acf2:	2000      	movs	r0, #0
  35acf4:	2b01      	cmp	r3, #1
  35acf6:	dd03      	ble.n	35ad00 <_ZN5Menus16ServiceCarRental8GotFocusEv+0x40>
  35acf8:	23f4      	movs	r3, #244
  35acfa:	005b      	lsls	r3, r3, #1
  35acfc:	58e3      	ldr	r3, [r4, r3]
  35acfe:	6858      	ldr	r0, [r3, #4]
  35ad00:	2102      	movs	r1, #2
  35ad02:	2201      	movs	r2, #1
  35ad04:	f007 f8ee 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  35ad08:	23f6      	movs	r3, #246
  35ad0a:	005b      	lsls	r3, r3, #1
  35ad0c:	58e3      	ldr	r3, [r4, r3]
  35ad0e:	2700      	movs	r7, #0
  35ad10:	2b12      	cmp	r3, #18
  35ad12:	dd03      	ble.n	35ad1c <_ZN5Menus16ServiceCarRental8GotFocusEv+0x5c>
  35ad14:	23f4      	movs	r3, #244
  35ad16:	005b      	lsls	r3, r3, #1
  35ad18:	58e3      	ldr	r3, [r4, r3]
  35ad1a:	6c9f      	ldr	r7, [r3, #72]
  35ad1c:	1c38      	adds	r0, r7, #0
  35ad1e:	1c29      	adds	r1, r5, #0
  35ad20:	f003 f986 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35ad24:	4b0b      	ldr	r3, [pc, #44]	(35ad54 <_ZN5Menus16ServiceCarRental8GotFocusEv+0x94>)
  35ad26:	1c38      	adds	r0, r7, #0
  35ad28:	58f3      	ldr	r3, [r6, r3]
  35ad2a:	681b      	ldr	r3, [r3, #0]
  35ad2c:	3b01      	subs	r3, #1
  35ad2e:	17d9      	asrs	r1, r3, #31
  35ad30:	0f89      	lsrs	r1, r1, #30
  35ad32:	18c9      	adds	r1, r1, r3
  35ad34:	6f6b      	ldr	r3, [r5, #116]
  35ad36:	1089      	asrs	r1, r1, #2
  35ad38:	3101      	adds	r1, #1
  35ad3a:	109a      	asrs	r2, r3, #2
  35ad3c:	43db      	mvns	r3, r3
  35ad3e:	17db      	asrs	r3, r3, #31
  35ad40:	401a      	ands	r2, r3
  35ad42:	2301      	movs	r3, #1
  35ad44:	f003 f9c2 	bl	35e0cc <_ZN7Widgets6Arrows12SetPageCountEiib>
  35ad48:	2000      	movs	r0, #0
  35ad4a:	f057 fd39 	bl	3b27c0 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE>
  35ad4e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35ad50:	00318eae 	.word	0x00318eae
  35ad54:	00002474 	.word	0x00002474
