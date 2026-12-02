/* _ZN7Widgets5About7DisableEv
 * Widgets::About::Disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55140
 * Address: 0x00362b2d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55140
 * Status: analysis listing
 */

00362b2c <_ZN7Widgets5About7DisableEv>:
  362b2c:	b510      	push	{r4, lr}
  362b2e:	1c04      	adds	r4, r0, #0
  362b30:	f7ff ffae 	bl	362a90 <_ZN10MenuWidget7DisableEv>
  362b34:	6ae0      	ldr	r0, [r4, #44]
  362b36:	239c      	movs	r3, #156
  362b38:	005b      	lsls	r3, r3, #1
  362b3a:	6802      	ldr	r2, [r0, #0]
  362b3c:	58d3      	ldr	r3, [r2, r3]
  362b3e:	4798      	blx	r3
  362b40:	6ae1      	ldr	r1, [r4, #44]
  362b42:	1c02      	adds	r2, r0, #0
  362b44:	6220      	str	r0, [r4, #32]
  362b46:	2300      	movs	r3, #0
  362b48:	68a0      	ldr	r0, [r4, #8]
  362b4a:	f04d ff5f 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  362b4e:	bd10      	pop	{r4, pc}
