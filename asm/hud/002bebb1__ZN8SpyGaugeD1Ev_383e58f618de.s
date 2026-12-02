/* _ZN8SpyGaugeD1Ev
 * SpyGauge::~SpyGauge()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54462
 * Address: 0x002bebb1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SpyGauge
 * Source file candidate: SpyGauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54462
 * Status: analysis listing
 */

002bebb0 <_ZN8SpyGaugeD1Ev>:
  2bebb0:	b510      	push	{r4, lr}
  2bebb2:	4b08      	ldr	r3, [pc, #32]	(2bebd4 <_ZN8SpyGaugeD1Ev+0x24>)
  2bebb4:	4a08      	ldr	r2, [pc, #32]	(2bebd8 <_ZN8SpyGaugeD1Ev+0x28>)
  2bebb6:	1c04      	adds	r4, r0, #0
  2bebb8:	447b      	add	r3, pc
  2bebba:	589a      	ldr	r2, [r3, r2]
  2bebbc:	1c13      	adds	r3, r2, #0
  2bebbe:	3308      	adds	r3, #8
  2bebc0:	3270      	adds	r2, #112
  2bebc2:	6003      	str	r3, [r0, #0]
  2bebc4:	334c      	adds	r3, #76
  2bebc6:	6043      	str	r3, [r0, #4]
  2bebc8:	6082      	str	r2, [r0, #8]
  2bebca:	f7fb fa93 	bl	2ba0f4 <_ZN5GaugeD2Ev>
  2bebce:	1c20      	adds	r0, r4, #0
  2bebd0:	bd10      	pop	{r4, pc}
  2bebd2:	46c0      	nop			(mov r8, r8)
  2bebd4:	003b4fcc 	.word	0x003b4fcc
  2bebd8:	0000301c 	.word	0x0000301c
