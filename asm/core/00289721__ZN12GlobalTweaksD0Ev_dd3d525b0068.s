/* _ZN12GlobalTweaksD0Ev
 * GlobalTweaks::~GlobalTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58993
 * Address: 0x00289721  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlobalTweaks; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58993
 * Status: analysis listing
 */

00289720 <_ZN12GlobalTweaksD0Ev>:
  289720:	b510      	push	{r4, lr}
  289722:	4b07      	ldr	r3, [pc, #28]	(289740 <_ZN12GlobalTweaksD0Ev+0x20>)
  289724:	4a07      	ldr	r2, [pc, #28]	(289744 <_ZN12GlobalTweaksD0Ev+0x24>)
  289726:	1c04      	adds	r4, r0, #0
  289728:	447b      	add	r3, pc
  28972a:	589a      	ldr	r2, [r3, r2]
  28972c:	3208      	adds	r2, #8
  28972e:	6002      	str	r2, [r0, #0]
  289730:	f7ff ff86 	bl	289640 <_ZN6glitch8debugger10CTweakableD2Ev>
  289734:	1c20      	adds	r0, r4, #0
  289736:	f7f7 fe75 	bl	281424 <_ZdlPv>
  28973a:	1c20      	adds	r0, r4, #0
  28973c:	bd10      	pop	{r4, pc}
  28973e:	46c0      	nop			(mov r8, r8)
  289740:	003ea45c 	.word	0x003ea45c
  289744:	000011fc 	.word	0x000011fc
