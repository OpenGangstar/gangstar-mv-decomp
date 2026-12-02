/* _ZN10BackgroundD2Ev
 * Background::~Background()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63232
 * Address: 0x002b9541  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Background
 * Source file candidate: Background.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63232
 * Status: analysis listing
 */

002b9540 <_ZN10BackgroundD2Ev>:
  2b9540:	b510      	push	{r4, lr}
  2b9542:	4b08      	ldr	r3, [pc, #32]	(2b9564 <_ZN10BackgroundD2Ev+0x24>)
  2b9544:	4a08      	ldr	r2, [pc, #32]	(2b9568 <_ZN10BackgroundD2Ev+0x28>)
  2b9546:	1c04      	adds	r4, r0, #0
  2b9548:	447b      	add	r3, pc
  2b954a:	589a      	ldr	r2, [r3, r2]
  2b954c:	1c13      	adds	r3, r2, #0
  2b954e:	3308      	adds	r3, #8
  2b9550:	3270      	adds	r2, #112
  2b9552:	6003      	str	r3, [r0, #0]
  2b9554:	334c      	adds	r3, #76
  2b9556:	6043      	str	r3, [r0, #4]
  2b9558:	6082      	str	r2, [r0, #8]
  2b955a:	f001 f973 	bl	2ba844 <_ZN10HudElementD2Ev>
  2b955e:	1c20      	adds	r0, r4, #0
  2b9560:	bd10      	pop	{r4, pc}
  2b9562:	46c0      	nop			(mov r8, r8)
  2b9564:	003ba63c 	.word	0x003ba63c
  2b9568:	00002c2c 	.word	0x00002c2c
