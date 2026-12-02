/* _ZN7Widgets10Statistics6EnableEv
 * Widgets::Statistics::Enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49953
 * Address: 0x00362bdd  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49953
 * Status: analysis listing
 */

00362bdc <_ZN7Widgets10Statistics6EnableEv>:
  362bdc:	b510      	push	{r4, lr}
  362bde:	1c04      	adds	r4, r0, #0
  362be0:	f7ff ffda 	bl	362b98 <_ZN10MenuWidget6EnableEv>
  362be4:	6e23      	ldr	r3, [r4, #96]
  362be6:	68a0      	ldr	r0, [r4, #8]
  362be8:	6a61      	ldr	r1, [r4, #36]
  362bea:	6163      	str	r3, [r4, #20]
  362bec:	2200      	movs	r2, #0
  362bee:	2301      	movs	r3, #1
  362bf0:	f04d ff0c 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  362bf4:	bd10      	pop	{r4, pc}
