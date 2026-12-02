/* _ZN12EnvZoneTweakD1Ev
 * EnvZoneTweak::~EnvZoneTweak()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49603
 * Address: 0x0032182d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneTweak
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49603
 * Status: analysis listing
 */

0032182c <_ZN12EnvZoneTweakD1Ev>:
  32182c:	b510      	push	{r4, lr}
  32182e:	4b05      	ldr	r3, [pc, #20]	(321844 <_ZN12EnvZoneTweakD1Ev+0x18>)
  321830:	4a05      	ldr	r2, [pc, #20]	(321848 <_ZN12EnvZoneTweakD1Ev+0x1c>)
  321832:	1c04      	adds	r4, r0, #0
  321834:	447b      	add	r3, pc
  321836:	589a      	ldr	r2, [r3, r2]
  321838:	3208      	adds	r2, #8
  32183a:	6002      	str	r2, [r0, #0]
  32183c:	f767 ff00 	bl	289640 <_ZN6glitch8debugger10CTweakableD2Ev>
  321840:	1c20      	adds	r0, r4, #0
  321842:	bd10      	pop	{r4, pc}
  321844:	00352350 	.word	0x00352350
  321848:	000026d4 	.word	0x000026d4
