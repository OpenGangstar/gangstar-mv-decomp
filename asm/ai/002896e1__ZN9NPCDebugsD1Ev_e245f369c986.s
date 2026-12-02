/* _ZN9NPCDebugsD1Ev
 * NPCDebugs::~NPCDebugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52958
 * Address: 0x002896e1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPCDebugs; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52958
 * Status: analysis listing
 */

002896e0 <_ZN9NPCDebugsD1Ev>:
  2896e0:	b510      	push	{r4, lr}
  2896e2:	4b05      	ldr	r3, [pc, #20]	(2896f8 <_ZN9NPCDebugsD1Ev+0x18>)
  2896e4:	4a05      	ldr	r2, [pc, #20]	(2896fc <_ZN9NPCDebugsD1Ev+0x1c>)
  2896e6:	1c04      	adds	r4, r0, #0
  2896e8:	447b      	add	r3, pc
  2896ea:	589a      	ldr	r2, [r3, r2]
  2896ec:	3208      	adds	r2, #8
  2896ee:	6002      	str	r2, [r0, #0]
  2896f0:	f7ff ffa6 	bl	289640 <_ZN6glitch8debugger10CTweakableD2Ev>
  2896f4:	1c20      	adds	r0, r4, #0
  2896f6:	bd10      	pop	{r4, pc}
  2896f8:	003ea49c 	.word	0x003ea49c
  2896fc:	00002050 	.word	0x00002050
