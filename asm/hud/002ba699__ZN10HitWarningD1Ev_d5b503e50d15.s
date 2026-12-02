/* _ZN10HitWarningD1Ev
 * HitWarning::~HitWarning()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46047
 * Address: 0x002ba699  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HitWarning
 * Source file candidate: HitWarning.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46047
 * Status: analysis listing
 */

002ba698 <_ZN10HitWarningD1Ev>:
  2ba698:	b510      	push	{r4, lr}
  2ba69a:	4b08      	ldr	r3, [pc, #32]	(2ba6bc <_ZN10HitWarningD1Ev+0x24>)
  2ba69c:	4a08      	ldr	r2, [pc, #32]	(2ba6c0 <_ZN10HitWarningD1Ev+0x28>)
  2ba69e:	1c04      	adds	r4, r0, #0
  2ba6a0:	447b      	add	r3, pc
  2ba6a2:	589a      	ldr	r2, [r3, r2]
  2ba6a4:	1c13      	adds	r3, r2, #0
  2ba6a6:	3308      	adds	r3, #8
  2ba6a8:	3270      	adds	r2, #112
  2ba6aa:	6003      	str	r3, [r0, #0]
  2ba6ac:	334c      	adds	r3, #76
  2ba6ae:	6043      	str	r3, [r0, #4]
  2ba6b0:	6082      	str	r2, [r0, #8]
  2ba6b2:	f000 f8c7 	bl	2ba844 <_ZN10HudElementD2Ev>
  2ba6b6:	1c20      	adds	r0, r4, #0
  2ba6b8:	bd10      	pop	{r4, pc}
  2ba6ba:	46c0      	nop			(mov r8, r8)
  2ba6bc:	003b94e4 	.word	0x003b94e4
  2ba6c0:	00002298 	.word	0x00002298
