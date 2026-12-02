/* _ZN7Widgets10Statistics7DisableEv
 * Widgets::Statistics::Disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50134
 * Address: 0x00362ae5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50134
 * Status: analysis listing
 */

00362ae4 <_ZN7Widgets10Statistics7DisableEv>:
  362ae4:	b510      	push	{r4, lr}
  362ae6:	1c04      	adds	r4, r0, #0
  362ae8:	f7ff ffd2 	bl	362a90 <_ZN10MenuWidget7DisableEv>
  362aec:	6a60      	ldr	r0, [r4, #36]
  362aee:	239c      	movs	r3, #156
  362af0:	005b      	lsls	r3, r3, #1
  362af2:	6802      	ldr	r2, [r0, #0]
  362af4:	58d3      	ldr	r3, [r2, r3]
  362af6:	4798      	blx	r3
  362af8:	6a61      	ldr	r1, [r4, #36]
  362afa:	1c02      	adds	r2, r0, #0
  362afc:	6220      	str	r0, [r4, #32]
  362afe:	2300      	movs	r3, #0
  362b00:	68a0      	ldr	r0, [r4, #8]
  362b02:	f04d ff83 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  362b06:	bd10      	pop	{r4, pc}
