/* _ZN12EnvZoneTweakD0Ev
 * EnvZoneTweak::~EnvZoneTweak()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68761
 * Address: 0x0032184d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneTweak
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68761
 * Status: analysis listing
 */

0032184c <_ZN12EnvZoneTweakD0Ev>:
  32184c:	b510      	push	{r4, lr}
  32184e:	4b07      	ldr	r3, [pc, #28]	(32186c <_ZN12EnvZoneTweakD0Ev+0x20>)
  321850:	4a07      	ldr	r2, [pc, #28]	(321870 <_ZN12EnvZoneTweakD0Ev+0x24>)
  321852:	1c04      	adds	r4, r0, #0
  321854:	447b      	add	r3, pc
  321856:	589a      	ldr	r2, [r3, r2]
  321858:	3208      	adds	r2, #8
  32185a:	6002      	str	r2, [r0, #0]
  32185c:	f767 fef0 	bl	289640 <_ZN6glitch8debugger10CTweakableD2Ev>
  321860:	1c20      	adds	r0, r4, #0
  321862:	f75f fddf 	bl	281424 <_ZdlPv>
  321866:	1c20      	adds	r0, r4, #0
  321868:	bd10      	pop	{r4, pc}
  32186a:	46c0      	nop			(mov r8, r8)
  32186c:	00352330 	.word	0x00352330
  321870:	000026d4 	.word	0x000026d4
