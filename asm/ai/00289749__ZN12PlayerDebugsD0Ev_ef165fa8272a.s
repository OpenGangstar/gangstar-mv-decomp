/* _ZN12PlayerDebugsD0Ev
 * PlayerDebugs::~PlayerDebugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57589
 * Address: 0x00289749  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerDebugs; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57589
 * Status: analysis listing
 */

00289748 <_ZN12PlayerDebugsD0Ev>:
  289748:	b510      	push	{r4, lr}
  28974a:	4b07      	ldr	r3, [pc, #28]	(289768 <_ZN12PlayerDebugsD0Ev+0x20>)
  28974c:	4a07      	ldr	r2, [pc, #28]	(28976c <_ZN12PlayerDebugsD0Ev+0x24>)
  28974e:	1c04      	adds	r4, r0, #0
  289750:	447b      	add	r3, pc
  289752:	589a      	ldr	r2, [r3, r2]
  289754:	3208      	adds	r2, #8
  289756:	6002      	str	r2, [r0, #0]
  289758:	f7ff ff72 	bl	289640 <_ZN6glitch8debugger10CTweakableD2Ev>
  28975c:	1c20      	adds	r0, r4, #0
  28975e:	f7f7 fe61 	bl	281424 <_ZdlPv>
  289762:	1c20      	adds	r0, r4, #0
  289764:	bd10      	pop	{r4, pc}
  289766:	46c0      	nop			(mov r8, r8)
  289768:	003ea434 	.word	0x003ea434
  28976c:	00002f74 	.word	0x00002f74
