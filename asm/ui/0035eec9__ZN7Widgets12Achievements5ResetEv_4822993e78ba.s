/* _ZN7Widgets12Achievements5ResetEv
 * Widgets::Achievements::Reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58525
 * Address: 0x0035eec9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58525
 * Status: analysis listing
 */

0035eec8 <_ZN7Widgets12Achievements5ResetEv>:
  35eec8:	b510      	push	{r4, lr}
  35eeca:	228c      	movs	r2, #140
  35eecc:	5882      	ldr	r2, [r0, r2]
  35eece:	1c03      	adds	r3, r0, #0
  35eed0:	6a99      	ldr	r1, [r3, #40]
  35eed2:	6142      	str	r2, [r0, #20]
  35eed4:	2301      	movs	r3, #1
  35eed6:	6880      	ldr	r0, [r0, #8]
  35eed8:	2200      	movs	r2, #0
  35eeda:	f051 fd97 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  35eede:	bd10      	pop	{r4, pc}
