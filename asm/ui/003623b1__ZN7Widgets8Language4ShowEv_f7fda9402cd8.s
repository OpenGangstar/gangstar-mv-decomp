/* _ZN7Widgets8Language4ShowEv
 * Widgets::Language::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62647
 * Address: 0x003623b1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62647
 * Status: analysis listing
 */

003623b0 <_ZN7Widgets8Language4ShowEv>:
  3623b0:	b510      	push	{r4, lr}
  3623b2:	1c04      	adds	r4, r0, #0
  3623b4:	f7ff ff5c 	bl	362270 <_ZN10MenuWidget4ShowEv>
  3623b8:	f720 f826 	bl	282408 <_ZN11Application11GetInstanceEv>
  3623bc:	4b04      	ldr	r3, [pc, #16]	(3623d0 <_ZN7Widgets8Language4ShowEv+0x20>)
  3623be:	58c3      	ldr	r3, [r0, r3]
  3623c0:	1c20      	adds	r0, r4, #0
  3623c2:	685b      	ldr	r3, [r3, #4]
  3623c4:	6163      	str	r3, [r4, #20]
  3623c6:	6823      	ldr	r3, [r4, #0]
  3623c8:	699b      	ldr	r3, [r3, #24]
  3623ca:	4798      	blx	r3
  3623cc:	bd10      	pop	{r4, pc}
  3623ce:	46c0      	nop			(mov r8, r8)
  3623d0:	000179e0 	.word	0x000179e0
