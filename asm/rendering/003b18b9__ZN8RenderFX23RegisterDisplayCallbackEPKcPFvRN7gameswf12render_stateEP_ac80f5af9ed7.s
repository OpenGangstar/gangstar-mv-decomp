/* _ZN8RenderFX23RegisterDisplayCallbackEPKcPFvRN7gameswf12render_stateEPvES5_
 * RenderFX::RegisterDisplayCallback(char const*, void (*)(gameswf::render_state&, void*), void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69649
 * Address: 0x003b18b9  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69649
 * Status: analysis listing
 */

003b18b8 <_ZN8RenderFX23RegisterDisplayCallbackEPKcPFvRN7gameswf12render_stateEPvES5_>:
  3b18b8:	b570      	push	{r4, r5, r6, lr}
  3b18ba:	1c16      	adds	r6, r2, #0
  3b18bc:	1c1d      	adds	r5, r3, #0
  3b18be:	1c04      	adds	r4, r0, #0
  3b18c0:	f7ff ffd6 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b18c4:	1c32      	adds	r2, r6, #0
  3b18c6:	1c01      	adds	r1, r0, #0
  3b18c8:	1c2b      	adds	r3, r5, #0
  3b18ca:	1c20      	adds	r0, r4, #0
  3b18cc:	f7ff f904 	bl	3b0ad8 <_ZN8RenderFX23RegisterDisplayCallbackEPN7gameswf9characterEPFvRNS0_12render_stateEPvES5_>
  3b18d0:	bd70      	pop	{r4, r5, r6, pc}
