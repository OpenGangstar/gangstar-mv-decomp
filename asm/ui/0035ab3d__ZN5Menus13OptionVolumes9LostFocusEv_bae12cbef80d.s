/* _ZN5Menus13OptionVolumes9LostFocusEv
 * Menus::OptionVolumes::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46612
 * Address: 0x0035ab3d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46612
 * Status: analysis listing
 */

0035ab3c <_ZN5Menus13OptionVolumes9LostFocusEv>:
  35ab3c:	b510      	push	{r4, lr}
  35ab3e:	f7ff ff2b 	bl	35a998 <_ZN5Menus7Options8GotFocusEv>
  35ab42:	f7fb f9cb 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35ab46:	23f6      	movs	r3, #246
  35ab48:	005b      	lsls	r3, r3, #1
  35ab4a:	58c2      	ldr	r2, [r0, r3]
  35ab4c:	2300      	movs	r3, #0
  35ab4e:	2a07      	cmp	r2, #7
  35ab50:	dd03      	ble.n	35ab5a <_ZN5Menus13OptionVolumes9LostFocusEv+0x1e>
  35ab52:	23f4      	movs	r3, #244
  35ab54:	005b      	lsls	r3, r3, #1
  35ab56:	58c3      	ldr	r3, [r0, r3]
  35ab58:	69db      	ldr	r3, [r3, #28]
  35ab5a:	1c18      	adds	r0, r3, #0
  35ab5c:	2100      	movs	r1, #0
  35ab5e:	f003 fa67 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35ab62:	bd10      	pop	{r4, pc}
