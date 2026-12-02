/* _ZN7Widgets12Achievements6EnableEv
 * Widgets::Achievements::Enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52668
 * Address: 0x00362bf9  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52668
 * Status: analysis listing
 */

00362bf8 <_ZN7Widgets12Achievements6EnableEv>:
  362bf8:	b510      	push	{r4, lr}
  362bfa:	1c04      	adds	r4, r0, #0
  362bfc:	f7ff ffcc 	bl	362b98 <_ZN10MenuWidget6EnableEv>
  362c00:	1c20      	adds	r0, r4, #0
  362c02:	f7fc f961 	bl	35eec8 <_ZN7Widgets12Achievements5ResetEv>
  362c06:	bd10      	pop	{r4, pc}
