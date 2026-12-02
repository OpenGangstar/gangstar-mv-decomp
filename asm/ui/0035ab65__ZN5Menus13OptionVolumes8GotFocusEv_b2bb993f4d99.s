/* _ZN5Menus13OptionVolumes8GotFocusEv
 * Menus::OptionVolumes::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70790
 * Address: 0x0035ab65  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70790
 * Status: analysis listing
 */

0035ab64 <_ZN5Menus13OptionVolumes8GotFocusEv>:
  35ab64:	b570      	push	{r4, r5, r6, lr}
  35ab66:	1c05      	adds	r5, r0, #0
  35ab68:	f7fb f9b8 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35ab6c:	23f6      	movs	r3, #246
  35ab6e:	005b      	lsls	r3, r3, #1
  35ab70:	58c3      	ldr	r3, [r0, r3]
  35ab72:	1c04      	adds	r4, r0, #0
  35ab74:	2600      	movs	r6, #0
  35ab76:	2b07      	cmp	r3, #7
  35ab78:	dd03      	ble.n	35ab82 <_ZN5Menus13OptionVolumes8GotFocusEv+0x1e>
  35ab7a:	23f4      	movs	r3, #244
  35ab7c:	005b      	lsls	r3, r3, #1
  35ab7e:	58c3      	ldr	r3, [r0, r3]
  35ab80:	69de      	ldr	r6, [r3, #28]
  35ab82:	f72a fa0b 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35ab86:	f013 fba1 	bl	36e2cc <_ZNK12SoundManager11getPlaylistEv>
  35ab8a:	1c01      	adds	r1, r0, #0
  35ab8c:	6728      	str	r0, [r5, #112]
  35ab8e:	1c30      	adds	r0, r6, #0
  35ab90:	f003 faec 	bl	35e16c <_ZN7Widgets7Volumes11SetPlaylistEi>
  35ab94:	1c30      	adds	r0, r6, #0
  35ab96:	1c29      	adds	r1, r5, #0
  35ab98:	f003 fa4a 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35ab9c:	1c28      	adds	r0, r5, #0
  35ab9e:	f7ff fefb 	bl	35a998 <_ZN5Menus7Options8GotFocusEv>
  35aba2:	23f6      	movs	r3, #246
  35aba4:	005b      	lsls	r3, r3, #1
  35aba6:	58e3      	ldr	r3, [r4, r3]
  35aba8:	2000      	movs	r0, #0
  35abaa:	2b01      	cmp	r3, #1
  35abac:	dd03      	ble.n	35abb6 <_ZN5Menus13OptionVolumes8GotFocusEv+0x52>
  35abae:	23f4      	movs	r3, #244
  35abb0:	005b      	lsls	r3, r3, #1
  35abb2:	58e3      	ldr	r3, [r4, r3]
  35abb4:	6858      	ldr	r0, [r3, #4]
  35abb6:	2100      	movs	r1, #0
  35abb8:	2201      	movs	r2, #1
  35abba:	f007 f993 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  35abbe:	bd70      	pop	{r4, r5, r6, pc}
