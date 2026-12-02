/* _ZN7Widgets5About12SetStringIDsEii
 * Widgets::About::SetStringIDs(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63120
 * Address: 0x0035eee1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63120
 * Status: analysis listing
 */

0035eee0 <_ZN7Widgets5About12SetStringIDsEii>:
  35eee0:	b510      	push	{r4, lr}
  35eee2:	1c03      	adds	r3, r0, #0
  35eee4:	6282      	str	r2, [r0, #40]
  35eee6:	2200      	movs	r2, #0
  35eee8:	6241      	str	r1, [r0, #36]
  35eeea:	6142      	str	r2, [r0, #20]
  35eeec:	6ad9      	ldr	r1, [r3, #44]
  35eeee:	6880      	ldr	r0, [r0, #8]
  35eef0:	2301      	movs	r3, #1
  35eef2:	f051 fd8b 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  35eef6:	bd10      	pop	{r4, pc}
