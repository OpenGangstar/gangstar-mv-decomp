/* _ZN11RetroEffectD2Ev
 * RetroEffect::~RetroEffect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56899
 * Address: 0x002bd041  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RetroEffect
 * Source file candidate: RetroEffect.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56899
 * Status: analysis listing
 */

002bd040 <_ZN11RetroEffectD2Ev>:
  2bd040:	b510      	push	{r4, lr}
  2bd042:	4b0a      	ldr	r3, [pc, #40]	(2bd06c <_ZN11RetroEffectD2Ev+0x2c>)
  2bd044:	4a0a      	ldr	r2, [pc, #40]	(2bd070 <_ZN11RetroEffectD2Ev+0x30>)
  2bd046:	1c04      	adds	r4, r0, #0
  2bd048:	447b      	add	r3, pc
  2bd04a:	589a      	ldr	r2, [r3, r2]
  2bd04c:	1c13      	adds	r3, r2, #0
  2bd04e:	3308      	adds	r3, #8
  2bd050:	3270      	adds	r2, #112
  2bd052:	6003      	str	r3, [r0, #0]
  2bd054:	334c      	adds	r3, #76
  2bd056:	6043      	str	r3, [r0, #4]
  2bd058:	6082      	str	r2, [r0, #8]
  2bd05a:	3058      	adds	r0, #88
  2bd05c:	f7c6 fdb2 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2bd060:	1c20      	adds	r0, r4, #0
  2bd062:	f7fd fbef 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bd066:	1c20      	adds	r0, r4, #0
  2bd068:	bd10      	pop	{r4, pc}
  2bd06a:	46c0      	nop			(mov r8, r8)
  2bd06c:	003b6b3c 	.word	0x003b6b3c
  2bd070:	000011d8 	.word	0x000011d8
