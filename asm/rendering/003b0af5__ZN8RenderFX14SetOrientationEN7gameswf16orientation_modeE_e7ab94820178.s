/* _ZN8RenderFX14SetOrientationEN7gameswf16orientation_modeE
 * RenderFX::SetOrientation(gameswf::orientation_mode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62238
 * Address: 0x003b0af5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62238
 * Status: analysis listing
 */

003b0af4 <_ZN8RenderFX14SetOrientationEN7gameswf16orientation_modeE>:
  3b0af4:	b510      	push	{r4, lr}
  3b0af6:	4b05      	ldr	r3, [pc, #20]	(3b0b0c <_ZN8RenderFX14SetOrientationEN7gameswf16orientation_modeE+0x18>)
  3b0af8:	4a05      	ldr	r2, [pc, #20]	(3b0b10 <_ZN8RenderFX14SetOrientationEN7gameswf16orientation_modeE+0x1c>)
  3b0afa:	447b      	add	r3, pc
  3b0afc:	589b      	ldr	r3, [r3, r2]
  3b0afe:	6818      	ldr	r0, [r3, #0]
  3b0b00:	23a8      	movs	r3, #168
  3b0b02:	6802      	ldr	r2, [r0, #0]
  3b0b04:	58d3      	ldr	r3, [r2, r3]
  3b0b06:	4798      	blx	r3
  3b0b08:	bd10      	pop	{r4, pc}
  3b0b0a:	46c0      	nop			(mov r8, r8)
  3b0b0c:	002c308a 	.word	0x002c308a
  3b0b10:	000029f0 	.word	0x000029f0
