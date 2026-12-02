/* _ZN11OptimTweaksD1Ev
 * OptimTweaks::~OptimTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60767
 * Address: 0x00289701  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:OptimTweaks; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60767
 * Status: analysis listing
 */

00289700 <_ZN11OptimTweaksD1Ev>:
  289700:	b510      	push	{r4, lr}
  289702:	4b05      	ldr	r3, [pc, #20]	(289718 <_ZN11OptimTweaksD1Ev+0x18>)
  289704:	4a05      	ldr	r2, [pc, #20]	(28971c <_ZN11OptimTweaksD1Ev+0x1c>)
  289706:	1c04      	adds	r4, r0, #0
  289708:	447b      	add	r3, pc
  28970a:	589a      	ldr	r2, [r3, r2]
  28970c:	3208      	adds	r2, #8
  28970e:	6002      	str	r2, [r0, #0]
  289710:	f7ff ff96 	bl	289640 <_ZN6glitch8debugger10CTweakableD2Ev>
  289714:	1c20      	adds	r0, r4, #0
  289716:	bd10      	pop	{r4, pc}
  289718:	003ea47c 	.word	0x003ea47c
  28971c:	00002ef8 	.word	0x00002ef8
