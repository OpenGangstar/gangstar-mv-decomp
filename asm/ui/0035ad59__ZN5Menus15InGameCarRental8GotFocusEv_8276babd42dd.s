/* _ZN5Menus15InGameCarRental8GotFocusEv
 * Menus::InGameCarRental::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58639
 * Address: 0x0035ad59  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58639
 * Status: analysis listing
 */

0035ad58 <_ZN5Menus15InGameCarRental8GotFocusEv>:
  35ad58:	b510      	push	{r4, lr}
  35ad5a:	f7ff ffb1 	bl	35acc0 <_ZN5Menus16ServiceCarRental8GotFocusEv>
  35ad5e:	f7fb f8bd 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35ad62:	23f6      	movs	r3, #246
  35ad64:	005b      	lsls	r3, r3, #1
  35ad66:	58c3      	ldr	r3, [r0, r3]
  35ad68:	2400      	movs	r4, #0
  35ad6a:	2b01      	cmp	r3, #1
  35ad6c:	dd03      	ble.n	35ad76 <_ZN5Menus15InGameCarRental8GotFocusEv+0x1e>
  35ad6e:	23f4      	movs	r3, #244
  35ad70:	005b      	lsls	r3, r3, #1
  35ad72:	58c3      	ldr	r3, [r0, r3]
  35ad74:	685c      	ldr	r4, [r3, #4]
  35ad76:	1c20      	adds	r0, r4, #0
  35ad78:	f004 f842 	bl	35ee00 <_ZN7Widgets6IGMenu11HideButtonsEv>
  35ad7c:	1c20      	adds	r0, r4, #0
  35ad7e:	4902      	ldr	r1, [pc, #8]	(35ad88 <_ZN5Menus15InGameCarRental8GotFocusEv+0x30>)
  35ad80:	f003 f998 	bl	35e0b4 <_ZN7Widgets6IGMenu12SetTitleTextEi>
  35ad84:	bd10      	pop	{r4, pc}
  35ad86:	46c0      	nop			(mov r8, r8)
  35ad88:	0000103f 	.word	0x0000103f
