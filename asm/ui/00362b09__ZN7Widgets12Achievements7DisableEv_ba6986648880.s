/* _ZN7Widgets12Achievements7DisableEv
 * Widgets::Achievements::Disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57212
 * Address: 0x00362b09  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57212
 * Status: analysis listing
 */

00362b08 <_ZN7Widgets12Achievements7DisableEv>:
  362b08:	b510      	push	{r4, lr}
  362b0a:	1c04      	adds	r4, r0, #0
  362b0c:	f7ff ffc0 	bl	362a90 <_ZN10MenuWidget7DisableEv>
  362b10:	6aa0      	ldr	r0, [r4, #40]
  362b12:	239c      	movs	r3, #156
  362b14:	005b      	lsls	r3, r3, #1
  362b16:	6802      	ldr	r2, [r0, #0]
  362b18:	58d3      	ldr	r3, [r2, r3]
  362b1a:	4798      	blx	r3
  362b1c:	6aa1      	ldr	r1, [r4, #40]
  362b1e:	1c02      	adds	r2, r0, #0
  362b20:	6220      	str	r0, [r4, #32]
  362b22:	2300      	movs	r3, #0
  362b24:	68a0      	ldr	r0, [r4, #8]
  362b26:	f04d ff71 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  362b2a:	bd10      	pop	{r4, pc}
