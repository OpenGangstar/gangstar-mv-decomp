/* _ZN7Widgets6Dialog4ShowEv
 * Widgets::Dialog::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64055
 * Address: 0x00362541  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64055
 * Status: analysis listing
 */

00362540 <_ZN7Widgets6Dialog4ShowEv>:
  362540:	b510      	push	{r4, lr}
  362542:	1c04      	adds	r4, r0, #0
  362544:	f7ff fe94 	bl	362270 <_ZN10MenuWidget4ShowEv>
  362548:	2301      	movs	r3, #1
  36254a:	425b      	negs	r3, r3
  36254c:	61a3      	str	r3, [r4, #24]
  36254e:	bd10      	pop	{r4, pc}
