/* _ZN5Menus14OptionControls8GotFocusEv
 * Menus::OptionControls::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65643
 * Address: 0x0035ab11  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65643
 * Status: analysis listing
 */

0035ab10 <_ZN5Menus14OptionControls8GotFocusEv>:
  35ab10:	b510      	push	{r4, lr}
  35ab12:	f7ff ff41 	bl	35a998 <_ZN5Menus7Options8GotFocusEv>
  35ab16:	f7fb f9e1 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35ab1a:	23f6      	movs	r3, #246
  35ab1c:	005b      	lsls	r3, r3, #1
  35ab1e:	58c2      	ldr	r2, [r0, r3]
  35ab20:	2300      	movs	r3, #0
  35ab22:	2a01      	cmp	r2, #1
  35ab24:	dd03      	ble.n	35ab2e <_ZN5Menus14OptionControls8GotFocusEv+0x1e>
  35ab26:	23f4      	movs	r3, #244
  35ab28:	005b      	lsls	r3, r3, #1
  35ab2a:	58c3      	ldr	r3, [r0, r3]
  35ab2c:	685b      	ldr	r3, [r3, #4]
  35ab2e:	1c18      	adds	r0, r3, #0
  35ab30:	2101      	movs	r1, #1
  35ab32:	2201      	movs	r2, #1
  35ab34:	f007 f9d6 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  35ab38:	bd10      	pop	{r4, pc}
