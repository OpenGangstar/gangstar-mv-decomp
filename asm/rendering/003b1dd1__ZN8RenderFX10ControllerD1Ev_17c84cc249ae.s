/* _ZN8RenderFX10ControllerD1Ev
 * RenderFX::Controller::~Controller()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55849
 * Address: 0x003b1dd1  Size: 0x3a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55849
 * Status: analysis listing
 */

003b1dd0 <_ZN8RenderFX10ControllerD1Ev>:
  3b1dd0:	b510      	push	{r4, lr}
  3b1dd2:	1c04      	adds	r4, r0, #0
  3b1dd4:	6a00      	ldr	r0, [r0, #32]
  3b1dd6:	2800      	cmp	r0, #0
  3b1dd8:	d001      	beq.n	3b1dde <_ZN8RenderFX10ControllerD1Ev+0xe>
  3b1dda:	f7c9 fc11 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b1dde:	69e0      	ldr	r0, [r4, #28]
  3b1de0:	2800      	cmp	r0, #0
  3b1de2:	d001      	beq.n	3b1de8 <_ZN8RenderFX10ControllerD1Ev+0x18>
  3b1de4:	f7c9 fc0c 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b1de8:	69a0      	ldr	r0, [r4, #24]
  3b1dea:	2800      	cmp	r0, #0
  3b1dec:	d001      	beq.n	3b1df2 <_ZN8RenderFX10ControllerD1Ev+0x22>
  3b1dee:	f7c9 fc07 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b1df2:	6960      	ldr	r0, [r4, #20]
  3b1df4:	2800      	cmp	r0, #0
  3b1df6:	d001      	beq.n	3b1dfc <_ZN8RenderFX10ControllerD1Ev+0x2c>
  3b1df8:	f7c9 fc02 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b1dfc:	6920      	ldr	r0, [r4, #16]
  3b1dfe:	2800      	cmp	r0, #0
  3b1e00:	d001      	beq.n	3b1e06 <_ZN8RenderFX10ControllerD1Ev+0x36>
  3b1e02:	f7c9 fbfd 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b1e06:	1c20      	adds	r0, r4, #0
  3b1e08:	bd10      	pop	{r4, pc}
