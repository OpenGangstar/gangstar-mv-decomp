/* _ZN10BackgroundD1Ev
 * Background::~Background()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58432
 * Address: 0x002b94ed  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Background
 * Source file candidate: Background.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58432
 * Status: analysis listing
 */

002b94ec <_ZN10BackgroundD1Ev>:
  2b94ec:	b510      	push	{r4, lr}
  2b94ee:	4b08      	ldr	r3, [pc, #32]	(2b9510 <_ZN10BackgroundD1Ev+0x24>)
  2b94f0:	4a08      	ldr	r2, [pc, #32]	(2b9514 <_ZN10BackgroundD1Ev+0x28>)
  2b94f2:	1c04      	adds	r4, r0, #0
  2b94f4:	447b      	add	r3, pc
  2b94f6:	589a      	ldr	r2, [r3, r2]
  2b94f8:	1c13      	adds	r3, r2, #0
  2b94fa:	3308      	adds	r3, #8
  2b94fc:	3270      	adds	r2, #112
  2b94fe:	6003      	str	r3, [r0, #0]
  2b9500:	334c      	adds	r3, #76
  2b9502:	6043      	str	r3, [r0, #4]
  2b9504:	6082      	str	r2, [r0, #8]
  2b9506:	f001 f99d 	bl	2ba844 <_ZN10HudElementD2Ev>
  2b950a:	1c20      	adds	r0, r4, #0
  2b950c:	bd10      	pop	{r4, pc}
  2b950e:	46c0      	nop			(mov r8, r8)
  2b9510:	003ba690 	.word	0x003ba690
  2b9514:	00002c2c 	.word	0x00002c2c
