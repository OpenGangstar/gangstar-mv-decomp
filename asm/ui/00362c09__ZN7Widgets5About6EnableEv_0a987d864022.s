/* _ZN7Widgets5About6EnableEv
 * Widgets::About::Enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49963
 * Address: 0x00362c09  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49963
 * Status: analysis listing
 */

00362c08 <_ZN7Widgets5About6EnableEv>:
  362c08:	b510      	push	{r4, lr}
  362c0a:	1c04      	adds	r4, r0, #0
  362c0c:	f7ff ffc4 	bl	362b98 <_ZN10MenuWidget6EnableEv>
  362c10:	2300      	movs	r3, #0
  362c12:	6163      	str	r3, [r4, #20]
  362c14:	68a0      	ldr	r0, [r4, #8]
  362c16:	6ae1      	ldr	r1, [r4, #44]
  362c18:	2200      	movs	r2, #0
  362c1a:	2301      	movs	r3, #1
  362c1c:	f04d fef6 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  362c20:	bd10      	pop	{r4, pc}
