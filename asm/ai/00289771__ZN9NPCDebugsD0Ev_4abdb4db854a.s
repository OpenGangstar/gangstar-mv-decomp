/* _ZN9NPCDebugsD0Ev
 * NPCDebugs::~NPCDebugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58956
 * Address: 0x00289771  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPCDebugs; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58956
 * Status: analysis listing
 */

00289770 <_ZN9NPCDebugsD0Ev>:
  289770:	b510      	push	{r4, lr}
  289772:	4b07      	ldr	r3, [pc, #28]	(289790 <_ZN9NPCDebugsD0Ev+0x20>)
  289774:	4a07      	ldr	r2, [pc, #28]	(289794 <_ZN9NPCDebugsD0Ev+0x24>)
  289776:	1c04      	adds	r4, r0, #0
  289778:	447b      	add	r3, pc
  28977a:	589a      	ldr	r2, [r3, r2]
  28977c:	3208      	adds	r2, #8
  28977e:	6002      	str	r2, [r0, #0]
  289780:	f7ff ff5e 	bl	289640 <_ZN6glitch8debugger10CTweakableD2Ev>
  289784:	1c20      	adds	r0, r4, #0
  289786:	f7f7 fe4d 	bl	281424 <_ZdlPv>
  28978a:	1c20      	adds	r0, r4, #0
  28978c:	bd10      	pop	{r4, pc}
  28978e:	46c0      	nop			(mov r8, r8)
  289790:	003ea40c 	.word	0x003ea40c
  289794:	00002050 	.word	0x00002050
