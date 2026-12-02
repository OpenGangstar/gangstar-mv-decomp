/* _ZN11OptimTweaksD0Ev
 * OptimTweaks::~OptimTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51825
 * Address: 0x00289799  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:OptimTweaks; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51825
 * Status: analysis listing
 */

00289798 <_ZN11OptimTweaksD0Ev>:
  289798:	b510      	push	{r4, lr}
  28979a:	4b07      	ldr	r3, [pc, #28]	(2897b8 <_ZN11OptimTweaksD0Ev+0x20>)
  28979c:	4a07      	ldr	r2, [pc, #28]	(2897bc <_ZN11OptimTweaksD0Ev+0x24>)
  28979e:	1c04      	adds	r4, r0, #0
  2897a0:	447b      	add	r3, pc
  2897a2:	589a      	ldr	r2, [r3, r2]
  2897a4:	3208      	adds	r2, #8
  2897a6:	6002      	str	r2, [r0, #0]
  2897a8:	f7ff ff4a 	bl	289640 <_ZN6glitch8debugger10CTweakableD2Ev>
  2897ac:	1c20      	adds	r0, r4, #0
  2897ae:	f7f7 fe39 	bl	281424 <_ZdlPv>
  2897b2:	1c20      	adds	r0, r4, #0
  2897b4:	bd10      	pop	{r4, pc}
  2897b6:	46c0      	nop			(mov r8, r8)
  2897b8:	003ea3e4 	.word	0x003ea3e4
  2897bc:	00002ef8 	.word	0x00002ef8
