/* _ZN5GaugeD2Ev
 * Gauge::~Gauge()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54146
 * Address: 0x002ba0f5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: Gauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54146
 * Status: analysis listing
 */

002ba0f4 <_ZN5GaugeD2Ev>:
  2ba0f4:	b510      	push	{r4, lr}
  2ba0f6:	4b08      	ldr	r3, [pc, #32]	(2ba118 <_ZN5GaugeD2Ev+0x24>)
  2ba0f8:	4a08      	ldr	r2, [pc, #32]	(2ba11c <_ZN5GaugeD2Ev+0x28>)
  2ba0fa:	1c04      	adds	r4, r0, #0
  2ba0fc:	447b      	add	r3, pc
  2ba0fe:	589a      	ldr	r2, [r3, r2]
  2ba100:	1c13      	adds	r3, r2, #0
  2ba102:	3308      	adds	r3, #8
  2ba104:	3270      	adds	r2, #112
  2ba106:	6003      	str	r3, [r0, #0]
  2ba108:	334c      	adds	r3, #76
  2ba10a:	6043      	str	r3, [r0, #4]
  2ba10c:	6082      	str	r2, [r0, #8]
  2ba10e:	f000 fb99 	bl	2ba844 <_ZN10HudElementD2Ev>
  2ba112:	1c20      	adds	r0, r4, #0
  2ba114:	bd10      	pop	{r4, pc}
  2ba116:	46c0      	nop			(mov r8, r8)
  2ba118:	003b9a88 	.word	0x003b9a88
  2ba11c:	00000934 	.word	0x00000934
