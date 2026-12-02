/* _ZN12GlobalTweaksD1Ev
 * GlobalTweaks::~GlobalTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49989
 * Address: 0x002896a1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlobalTweaks; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49989
 * Status: analysis listing
 */

002896a0 <_ZN12GlobalTweaksD1Ev>:
  2896a0:	b510      	push	{r4, lr}
  2896a2:	4b05      	ldr	r3, [pc, #20]	(2896b8 <_ZN12GlobalTweaksD1Ev+0x18>)
  2896a4:	4a05      	ldr	r2, [pc, #20]	(2896bc <_ZN12GlobalTweaksD1Ev+0x1c>)
  2896a6:	1c04      	adds	r4, r0, #0
  2896a8:	447b      	add	r3, pc
  2896aa:	589a      	ldr	r2, [r3, r2]
  2896ac:	3208      	adds	r2, #8
  2896ae:	6002      	str	r2, [r0, #0]
  2896b0:	f7ff ffc6 	bl	289640 <_ZN6glitch8debugger10CTweakableD2Ev>
  2896b4:	1c20      	adds	r0, r4, #0
  2896b6:	bd10      	pop	{r4, pc}
  2896b8:	003ea4dc 	.word	0x003ea4dc
  2896bc:	000011fc 	.word	0x000011fc
