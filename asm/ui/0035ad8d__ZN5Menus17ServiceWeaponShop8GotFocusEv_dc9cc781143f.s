/* _ZN5Menus17ServiceWeaponShop8GotFocusEv
 * Menus::ServiceWeaponShop::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65931
 * Address: 0x0035ad8d  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65931
 * Status: analysis listing
 */

0035ad8c <_ZN5Menus17ServiceWeaponShop8GotFocusEv>:
  35ad8c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35ad8e:	1c05      	adds	r5, r0, #0
  35ad90:	f7ff ff16 	bl	35abc0 <_ZN5Menus8Services8GotFocusEv>
  35ad94:	f7fb f8a2 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35ad98:	23f6      	movs	r3, #246
  35ad9a:	005b      	lsls	r3, r3, #1
  35ad9c:	4e1f      	ldr	r6, [pc, #124]	(35ae1c <_ZN5Menus17ServiceWeaponShop8GotFocusEv+0x90>)
  35ad9e:	58c3      	ldr	r3, [r0, r3]
  35ada0:	1c04      	adds	r4, r0, #0
  35ada2:	447e      	add	r6, pc
  35ada4:	2000      	movs	r0, #0
  35ada6:	2b03      	cmp	r3, #3
  35ada8:	dd03      	ble.n	35adb2 <_ZN5Menus17ServiceWeaponShop8GotFocusEv+0x26>
  35adaa:	23f4      	movs	r3, #244
  35adac:	005b      	lsls	r3, r3, #1
  35adae:	58e3      	ldr	r3, [r4, r3]
  35adb0:	68d8      	ldr	r0, [r3, #12]
  35adb2:	1c29      	adds	r1, r5, #0
  35adb4:	f003 f93c 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35adb8:	23f6      	movs	r3, #246
  35adba:	005b      	lsls	r3, r3, #1
  35adbc:	58e3      	ldr	r3, [r4, r3]
  35adbe:	2000      	movs	r0, #0
  35adc0:	2b01      	cmp	r3, #1
  35adc2:	dd03      	ble.n	35adcc <_ZN5Menus17ServiceWeaponShop8GotFocusEv+0x40>
  35adc4:	23f4      	movs	r3, #244
  35adc6:	005b      	lsls	r3, r3, #1
  35adc8:	58e3      	ldr	r3, [r4, r3]
  35adca:	6858      	ldr	r0, [r3, #4]
  35adcc:	2101      	movs	r1, #1
  35adce:	2201      	movs	r2, #1
  35add0:	f007 f888 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  35add4:	23f6      	movs	r3, #246
  35add6:	005b      	lsls	r3, r3, #1
  35add8:	58e3      	ldr	r3, [r4, r3]
  35adda:	2700      	movs	r7, #0
  35addc:	2b12      	cmp	r3, #18
  35adde:	dd03      	ble.n	35ade8 <_ZN5Menus17ServiceWeaponShop8GotFocusEv+0x5c>
  35ade0:	23f4      	movs	r3, #244
  35ade2:	005b      	lsls	r3, r3, #1
  35ade4:	58e3      	ldr	r3, [r4, r3]
  35ade6:	6c9f      	ldr	r7, [r3, #72]
  35ade8:	1c38      	adds	r0, r7, #0
  35adea:	1c29      	adds	r1, r5, #0
  35adec:	f003 f920 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35adf0:	4b0b      	ldr	r3, [pc, #44]	(35ae20 <_ZN5Menus17ServiceWeaponShop8GotFocusEv+0x94>)
  35adf2:	1c38      	adds	r0, r7, #0
  35adf4:	58f3      	ldr	r3, [r6, r3]
  35adf6:	681b      	ldr	r3, [r3, #0]
  35adf8:	3b01      	subs	r3, #1
  35adfa:	17d9      	asrs	r1, r3, #31
  35adfc:	0f89      	lsrs	r1, r1, #30
  35adfe:	18c9      	adds	r1, r1, r3
  35ae00:	6fab      	ldr	r3, [r5, #120]
  35ae02:	1089      	asrs	r1, r1, #2
  35ae04:	3101      	adds	r1, #1
  35ae06:	109a      	asrs	r2, r3, #2
  35ae08:	43db      	mvns	r3, r3
  35ae0a:	17db      	asrs	r3, r3, #31
  35ae0c:	401a      	ands	r2, r3
  35ae0e:	2301      	movs	r3, #1
  35ae10:	f003 f95c 	bl	35e0cc <_ZN7Widgets6Arrows12SetPageCountEiib>
  35ae14:	2000      	movs	r0, #0
  35ae16:	f057 fcd3 	bl	3b27c0 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE>
  35ae1a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35ae1c:	00318de2 	.word	0x00318de2
  35ae20:	00000b60 	.word	0x00000b60
