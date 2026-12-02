/* _ZN5Menus16InGameWeaponShop8GotFocusEv
 * Menus::InGameWeaponShop::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62137
 * Address: 0x0035ae25  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62137
 * Status: analysis listing
 */

0035ae24 <_ZN5Menus16InGameWeaponShop8GotFocusEv>:
  35ae24:	b510      	push	{r4, lr}
  35ae26:	f7ff ffb1 	bl	35ad8c <_ZN5Menus17ServiceWeaponShop8GotFocusEv>
  35ae2a:	f7fb f857 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35ae2e:	23f6      	movs	r3, #246
  35ae30:	005b      	lsls	r3, r3, #1
  35ae32:	58c3      	ldr	r3, [r0, r3]
  35ae34:	2400      	movs	r4, #0
  35ae36:	2b01      	cmp	r3, #1
  35ae38:	dd03      	ble.n	35ae42 <_ZN5Menus16InGameWeaponShop8GotFocusEv+0x1e>
  35ae3a:	23f4      	movs	r3, #244
  35ae3c:	005b      	lsls	r3, r3, #1
  35ae3e:	58c3      	ldr	r3, [r0, r3]
  35ae40:	685c      	ldr	r4, [r3, #4]
  35ae42:	1c20      	adds	r0, r4, #0
  35ae44:	f003 ffdc 	bl	35ee00 <_ZN7Widgets6IGMenu11HideButtonsEv>
  35ae48:	1c20      	adds	r0, r4, #0
  35ae4a:	4902      	ldr	r1, [pc, #8]	(35ae54 <_ZN5Menus16InGameWeaponShop8GotFocusEv+0x30>)
  35ae4c:	f003 f932 	bl	35e0b4 <_ZN7Widgets6IGMenu12SetTitleTextEi>
  35ae50:	bd10      	pop	{r4, pc}
  35ae52:	46c0      	nop			(mov r8, r8)
  35ae54:	00003017 	.word	0x00003017
