/* _ZN7Widgets6IGMenu4ShowEv
 * Widgets::IGMenu::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46246
 * Address: 0x00362531  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46246
 * Status: analysis listing
 */

00362530 <_ZN7Widgets6IGMenu4ShowEv>:
  362530:	b510      	push	{r4, lr}
  362532:	1c04      	adds	r4, r0, #0
  362534:	f7ff fe9c 	bl	362270 <_ZN10MenuWidget4ShowEv>
  362538:	1c20      	adds	r0, r4, #0
  36253a:	f7fc fc93 	bl	35ee64 <_ZN7Widgets6IGMenu11ShowButtonsEv>
  36253e:	bd10      	pop	{r4, pc}
