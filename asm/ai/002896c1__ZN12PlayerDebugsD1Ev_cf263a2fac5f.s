/* _ZN12PlayerDebugsD1Ev
 * PlayerDebugs::~PlayerDebugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61926
 * Address: 0x002896c1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerDebugs; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61926
 * Status: analysis listing
 */

002896c0 <_ZN12PlayerDebugsD1Ev>:
  2896c0:	b510      	push	{r4, lr}
  2896c2:	4b05      	ldr	r3, [pc, #20]	(2896d8 <_ZN12PlayerDebugsD1Ev+0x18>)
  2896c4:	4a05      	ldr	r2, [pc, #20]	(2896dc <_ZN12PlayerDebugsD1Ev+0x1c>)
  2896c6:	1c04      	adds	r4, r0, #0
  2896c8:	447b      	add	r3, pc
  2896ca:	589a      	ldr	r2, [r3, r2]
  2896cc:	3208      	adds	r2, #8
  2896ce:	6002      	str	r2, [r0, #0]
  2896d0:	f7ff ffb6 	bl	289640 <_ZN6glitch8debugger10CTweakableD2Ev>
  2896d4:	1c20      	adds	r0, r4, #0
  2896d6:	bd10      	pop	{r4, pc}
  2896d8:	003ea4bc 	.word	0x003ea4bc
  2896dc:	00002f74 	.word	0x00002f74
