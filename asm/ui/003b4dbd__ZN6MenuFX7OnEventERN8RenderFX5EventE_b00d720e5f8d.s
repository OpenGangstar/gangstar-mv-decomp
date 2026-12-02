/* _ZN6MenuFX7OnEventERN8RenderFX5EventE
 * MenuFX::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66046
 * Address: 0x003b4dbd  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66046
 * Status: analysis listing
 */

003b4dbc <_ZN6MenuFX7OnEventERN8RenderFX5EventE>:
  3b4dbc:	b510      	push	{r4, lr}
  3b4dbe:	238c      	movs	r3, #140
  3b4dc0:	005b      	lsls	r3, r3, #1
  3b4dc2:	58c3      	ldr	r3, [r0, r3]
  3b4dc4:	1c0c      	adds	r4, r1, #0
  3b4dc6:	2b00      	cmp	r3, #0
  3b4dc8:	dd06      	ble.n	3b4dd8 <_ZN6MenuFX7OnEventERN8RenderFX5EventE+0x1c>
  3b4dca:	6809      	ldr	r1, [r1, #0]
  3b4dcc:	f7ff ff6a 	bl	3b4ca4 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE>
  3b4dd0:	6803      	ldr	r3, [r0, #0]
  3b4dd2:	1c21      	adds	r1, r4, #0
  3b4dd4:	6adb      	ldr	r3, [r3, #44]
  3b4dd6:	4798      	blx	r3
  3b4dd8:	bd10      	pop	{r4, pc}
