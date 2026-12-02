/* _ZN10HitWarningD2Ev
 * HitWarning::~HitWarning()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64109
 * Address: 0x002ba6ed  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HitWarning
 * Source file candidate: HitWarning.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64109
 * Status: analysis listing
 */

002ba6ec <_ZN10HitWarningD2Ev>:
  2ba6ec:	b510      	push	{r4, lr}
  2ba6ee:	4b08      	ldr	r3, [pc, #32]	(2ba710 <_ZN10HitWarningD2Ev+0x24>)
  2ba6f0:	4a08      	ldr	r2, [pc, #32]	(2ba714 <_ZN10HitWarningD2Ev+0x28>)
  2ba6f2:	1c04      	adds	r4, r0, #0
  2ba6f4:	447b      	add	r3, pc
  2ba6f6:	589a      	ldr	r2, [r3, r2]
  2ba6f8:	1c13      	adds	r3, r2, #0
  2ba6fa:	3308      	adds	r3, #8
  2ba6fc:	3270      	adds	r2, #112
  2ba6fe:	6003      	str	r3, [r0, #0]
  2ba700:	334c      	adds	r3, #76
  2ba702:	6043      	str	r3, [r0, #4]
  2ba704:	6082      	str	r2, [r0, #8]
  2ba706:	f000 f89d 	bl	2ba844 <_ZN10HudElementD2Ev>
  2ba70a:	1c20      	adds	r0, r4, #0
  2ba70c:	bd10      	pop	{r4, pc}
  2ba70e:	46c0      	nop			(mov r8, r8)
  2ba710:	003b9490 	.word	0x003b9490
  2ba714:	00002298 	.word	0x00002298
