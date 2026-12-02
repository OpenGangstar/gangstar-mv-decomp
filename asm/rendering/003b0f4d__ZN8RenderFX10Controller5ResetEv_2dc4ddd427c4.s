/* _ZN8RenderFX10Controller5ResetEv
 * RenderFX::Controller::Reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64909
 * Address: 0x003b0f4d  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64909
 * Status: analysis listing
 */

003b0f4c <_ZN8RenderFX10Controller5ResetEv>:
  3b0f4c:	b510      	push	{r4, lr}
  3b0f4e:	1c04      	adds	r4, r0, #0
  3b0f50:	2100      	movs	r1, #0
  3b0f52:	3010      	adds	r0, #16
  3b0f54:	f7dc f80c 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b0f58:	1c20      	adds	r0, r4, #0
  3b0f5a:	3014      	adds	r0, #20
  3b0f5c:	2100      	movs	r1, #0
  3b0f5e:	f7dc f807 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b0f62:	1c20      	adds	r0, r4, #0
  3b0f64:	3018      	adds	r0, #24
  3b0f66:	2100      	movs	r1, #0
  3b0f68:	f7dc f802 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b0f6c:	1c20      	adds	r0, r4, #0
  3b0f6e:	301c      	adds	r0, #28
  3b0f70:	2100      	movs	r1, #0
  3b0f72:	f7db fffd 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b0f76:	1c20      	adds	r0, r4, #0
  3b0f78:	3020      	adds	r0, #32
  3b0f7a:	2100      	movs	r1, #0
  3b0f7c:	f7db fff8 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b0f80:	bd10      	pop	{r4, pc}
