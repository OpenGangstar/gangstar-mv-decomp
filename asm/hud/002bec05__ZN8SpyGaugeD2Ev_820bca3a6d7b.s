/* _ZN8SpyGaugeD2Ev
 * SpyGauge::~SpyGauge()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56036
 * Address: 0x002bec05  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SpyGauge
 * Source file candidate: SpyGauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56036
 * Status: analysis listing
 */

002bec04 <_ZN8SpyGaugeD2Ev>:
  2bec04:	b510      	push	{r4, lr}
  2bec06:	4b08      	ldr	r3, [pc, #32]	(2bec28 <_ZN8SpyGaugeD2Ev+0x24>)
  2bec08:	4a08      	ldr	r2, [pc, #32]	(2bec2c <_ZN8SpyGaugeD2Ev+0x28>)
  2bec0a:	1c04      	adds	r4, r0, #0
  2bec0c:	447b      	add	r3, pc
  2bec0e:	589a      	ldr	r2, [r3, r2]
  2bec10:	1c13      	adds	r3, r2, #0
  2bec12:	3308      	adds	r3, #8
  2bec14:	3270      	adds	r2, #112
  2bec16:	6003      	str	r3, [r0, #0]
  2bec18:	334c      	adds	r3, #76
  2bec1a:	6043      	str	r3, [r0, #4]
  2bec1c:	6082      	str	r2, [r0, #8]
  2bec1e:	f7fb fa69 	bl	2ba0f4 <_ZN5GaugeD2Ev>
  2bec22:	1c20      	adds	r0, r4, #0
  2bec24:	bd10      	pop	{r4, pc}
  2bec26:	46c0      	nop			(mov r8, r8)
  2bec28:	003b4f78 	.word	0x003b4f78
  2bec2c:	0000301c 	.word	0x0000301c
