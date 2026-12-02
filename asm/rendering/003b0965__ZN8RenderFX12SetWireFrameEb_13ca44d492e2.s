/* _ZN8RenderFX12SetWireFrameEb
 * RenderFX::SetWireFrame(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55111
 * Address: 0x003b0965  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55111
 * Status: analysis listing
 */

003b0964 <_ZN8RenderFX12SetWireFrameEb>:
  3b0964:	b510      	push	{r4, lr}
  3b0966:	4b05      	ldr	r3, [pc, #20]	(3b097c <_ZN8RenderFX12SetWireFrameEb+0x18>)
  3b0968:	4a05      	ldr	r2, [pc, #20]	(3b0980 <_ZN8RenderFX12SetWireFrameEb+0x1c>)
  3b096a:	1c01      	adds	r1, r0, #0
  3b096c:	447b      	add	r3, pc
  3b096e:	589b      	ldr	r3, [r3, r2]
  3b0970:	6818      	ldr	r0, [r3, #0]
  3b0972:	6803      	ldr	r3, [r0, #0]
  3b0974:	6c1b      	ldr	r3, [r3, #64]
  3b0976:	4798      	blx	r3
  3b0978:	bd10      	pop	{r4, pc}
  3b097a:	46c0      	nop			(mov r8, r8)
  3b097c:	002c3218 	.word	0x002c3218
  3b0980:	000029f0 	.word	0x000029f0
