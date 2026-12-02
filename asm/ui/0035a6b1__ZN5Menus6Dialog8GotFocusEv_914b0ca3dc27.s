/* _ZN5Menus6Dialog8GotFocusEv
 * Menus::Dialog::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67310
 * Address: 0x0035a6b1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67310
 * Status: analysis listing
 */

0035a6b0 <_ZN5Menus6Dialog8GotFocusEv>:
  35a6b0:	b510      	push	{r4, lr}
  35a6b2:	1c04      	adds	r4, r0, #0
  35a6b4:	f7ff ff2a 	bl	35a50c <_ZN9MenuState8GotFocusEv>
  35a6b8:	6823      	ldr	r3, [r4, #0]
  35a6ba:	1c20      	adds	r0, r4, #0
  35a6bc:	6c5b      	ldr	r3, [r3, #68]
  35a6be:	4798      	blx	r3
  35a6c0:	1c21      	adds	r1, r4, #0
  35a6c2:	f003 fcb5 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35a6c6:	f7fb fc09 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a6ca:	f7fb fd3b 	bl	356144 <_ZN11MenuManager10clearFocusEv>
  35a6ce:	bd10      	pop	{r4, pc}
