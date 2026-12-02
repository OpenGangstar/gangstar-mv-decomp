/* _ZN8ArmorBarD1Ev
 * ArmorBar::~ArmorBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61542
 * Address: 0x002b9339  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ArmorBar
 * Source file candidate: ArmorBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61542
 * Status: analysis listing
 */

002b9338 <_ZN8ArmorBarD1Ev>:
  2b9338:	b510      	push	{r4, lr}
  2b933a:	4b08      	ldr	r3, [pc, #32]	(2b935c <_ZN8ArmorBarD1Ev+0x24>)
  2b933c:	4a08      	ldr	r2, [pc, #32]	(2b9360 <_ZN8ArmorBarD1Ev+0x28>)
  2b933e:	1c04      	adds	r4, r0, #0
  2b9340:	447b      	add	r3, pc
  2b9342:	589a      	ldr	r2, [r3, r2]
  2b9344:	1c13      	adds	r3, r2, #0
  2b9346:	3308      	adds	r3, #8
  2b9348:	3270      	adds	r2, #112
  2b934a:	6003      	str	r3, [r0, #0]
  2b934c:	334c      	adds	r3, #76
  2b934e:	6043      	str	r3, [r0, #4]
  2b9350:	6082      	str	r2, [r0, #8]
  2b9352:	f000 fecf 	bl	2ba0f4 <_ZN5GaugeD2Ev>
  2b9356:	1c20      	adds	r0, r4, #0
  2b9358:	bd10      	pop	{r4, pc}
  2b935a:	46c0      	nop			(mov r8, r8)
  2b935c:	003ba844 	.word	0x003ba844
  2b9360:	0000175c 	.word	0x0000175c
