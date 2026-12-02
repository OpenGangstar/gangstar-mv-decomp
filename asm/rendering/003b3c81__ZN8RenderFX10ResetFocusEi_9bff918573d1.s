/* _ZN8RenderFX10ResetFocusEi
 * RenderFX::ResetFocus(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70864
 * Address: 0x003b3c81  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70864
 * Status: analysis listing
 */

003b3c80 <_ZN8RenderFX10ResetFocusEi>:
  3b3c80:	b570      	push	{r4, r5, r6, lr}
  3b3c82:	1c0c      	adds	r4, r1, #0
  3b3c84:	1c22      	adds	r2, r4, #0
  3b3c86:	2100      	movs	r1, #0
  3b3c88:	1c05      	adds	r5, r0, #0
  3b3c8a:	f7ff ff47 	bl	3b3b1c <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi>
  3b3c8e:	00a0      	lsls	r0, r4, #2
  3b3c90:	1900      	adds	r0, r0, r4
  3b3c92:	00c0      	lsls	r0, r0, #3
  3b3c94:	3078      	adds	r0, #120
  3b3c96:	1828      	adds	r0, r5, r0
  3b3c98:	2100      	movs	r1, #0
  3b3c9a:	f7d9 f969 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b3c9e:	bd70      	pop	{r4, r5, r6, pc}
