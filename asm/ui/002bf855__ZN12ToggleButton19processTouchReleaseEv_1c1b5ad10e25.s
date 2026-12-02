/* _ZN12ToggleButton19processTouchReleaseEv
 * ToggleButton::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49010
 * Address: 0x002bf855  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: ToggleButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49010
 * Status: analysis listing
 */

002bf854 <_ZN12ToggleButton19processTouchReleaseEv>:
  2bf854:	b510      	push	{r4, lr}
  2bf856:	1c04      	adds	r4, r0, #0
  2bf858:	f000 f918 	bl	2bfa8c <_ZN13VirtualButton19processTouchReleaseEv>
  2bf85c:	2200      	movs	r2, #0
  2bf85e:	2361      	movs	r3, #97
  2bf860:	54e2      	strb	r2, [r4, r3]
  2bf862:	bd10      	pop	{r4, pc}
