/* _ZN11AnalogStickD1Ev
 * AnalogStick::~AnalogStick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52095
 * Address: 0x002b8545  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52095
 * Status: analysis listing
 */

002b8544 <_ZN11AnalogStickD1Ev>:
  2b8544:	b510      	push	{r4, lr}
  2b8546:	4b08      	ldr	r3, [pc, #32]	(2b8568 <_ZN11AnalogStickD1Ev+0x24>)
  2b8548:	4a08      	ldr	r2, [pc, #32]	(2b856c <_ZN11AnalogStickD1Ev+0x28>)
  2b854a:	1c04      	adds	r4, r0, #0
  2b854c:	447b      	add	r3, pc
  2b854e:	589a      	ldr	r2, [r3, r2]
  2b8550:	1c13      	adds	r3, r2, #0
  2b8552:	3308      	adds	r3, #8
  2b8554:	3270      	adds	r2, #112
  2b8556:	6003      	str	r3, [r0, #0]
  2b8558:	334c      	adds	r3, #76
  2b855a:	6043      	str	r3, [r0, #4]
  2b855c:	6082      	str	r2, [r0, #8]
  2b855e:	f002 f971 	bl	2ba844 <_ZN10HudElementD2Ev>
  2b8562:	1c20      	adds	r0, r4, #0
  2b8564:	bd10      	pop	{r4, pc}
  2b8566:	46c0      	nop			(mov r8, r8)
  2b8568:	003bb638 	.word	0x003bb638
  2b856c:	00000a34 	.word	0x00000a34
