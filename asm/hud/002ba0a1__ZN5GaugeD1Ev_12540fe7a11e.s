/* _ZN5GaugeD1Ev
 * Gauge::~Gauge()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49236
 * Address: 0x002ba0a1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: Gauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49236
 * Status: analysis listing
 */

002ba0a0 <_ZN5GaugeD1Ev>:
  2ba0a0:	b510      	push	{r4, lr}
  2ba0a2:	4b08      	ldr	r3, [pc, #32]	(2ba0c4 <_ZN5GaugeD1Ev+0x24>)
  2ba0a4:	4a08      	ldr	r2, [pc, #32]	(2ba0c8 <_ZN5GaugeD1Ev+0x28>)
  2ba0a6:	1c04      	adds	r4, r0, #0
  2ba0a8:	447b      	add	r3, pc
  2ba0aa:	589a      	ldr	r2, [r3, r2]
  2ba0ac:	1c13      	adds	r3, r2, #0
  2ba0ae:	3308      	adds	r3, #8
  2ba0b0:	3270      	adds	r2, #112
  2ba0b2:	6003      	str	r3, [r0, #0]
  2ba0b4:	334c      	adds	r3, #76
  2ba0b6:	6043      	str	r3, [r0, #4]
  2ba0b8:	6082      	str	r2, [r0, #8]
  2ba0ba:	f000 fbc3 	bl	2ba844 <_ZN10HudElementD2Ev>
  2ba0be:	1c20      	adds	r0, r4, #0
  2ba0c0:	bd10      	pop	{r4, pc}
  2ba0c2:	46c0      	nop			(mov r8, r8)
  2ba0c4:	003b9adc 	.word	0x003b9adc
  2ba0c8:	00000934 	.word	0x00000934
