/* _ZN5Menus7Confirm8GotFocusEv
 * Menus::Confirm::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63791
 * Address: 0x0035a6d1  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63791
 * Status: analysis listing
 */

0035a6d0 <_ZN5Menus7Confirm8GotFocusEv>:
  35a6d0:	b510      	push	{r4, lr}
  35a6d2:	1c04      	adds	r4, r0, #0
  35a6d4:	f7ff ffec 	bl	35a6b0 <_ZN5Menus6Dialog8GotFocusEv>
  35a6d8:	2200      	movs	r2, #0
  35a6da:	2374      	movs	r3, #116
  35a6dc:	54e2      	strb	r2, [r4, r3]
  35a6de:	bd10      	pop	{r4, pc}
