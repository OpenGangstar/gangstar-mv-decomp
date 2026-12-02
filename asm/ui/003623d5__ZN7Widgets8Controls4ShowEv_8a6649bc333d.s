/* _ZN7Widgets8Controls4ShowEv
 * Widgets::Controls::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69767
 * Address: 0x003623d5  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69767
 * Status: analysis listing
 */

003623d4 <_ZN7Widgets8Controls4ShowEv>:
  3623d4:	b510      	push	{r4, lr}
  3623d6:	1c04      	adds	r4, r0, #0
  3623d8:	f7ff ff4a 	bl	362270 <_ZN10MenuWidget4ShowEv>
  3623dc:	6823      	ldr	r3, [r4, #0]
  3623de:	1c20      	adds	r0, r4, #0
  3623e0:	699b      	ldr	r3, [r3, #24]
  3623e2:	4798      	blx	r3
  3623e4:	bd10      	pop	{r4, pc}
