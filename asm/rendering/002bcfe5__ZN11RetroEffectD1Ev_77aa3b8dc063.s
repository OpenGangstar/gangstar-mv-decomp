/* _ZN11RetroEffectD1Ev
 * RetroEffect::~RetroEffect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51725
 * Address: 0x002bcfe5  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RetroEffect
 * Source file candidate: RetroEffect.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51725
 * Status: analysis listing
 */

002bcfe4 <_ZN11RetroEffectD1Ev>:
  2bcfe4:	b510      	push	{r4, lr}
  2bcfe6:	4b0a      	ldr	r3, [pc, #40]	(2bd010 <_ZN11RetroEffectD1Ev+0x2c>)
  2bcfe8:	4a0a      	ldr	r2, [pc, #40]	(2bd014 <_ZN11RetroEffectD1Ev+0x30>)
  2bcfea:	1c04      	adds	r4, r0, #0
  2bcfec:	447b      	add	r3, pc
  2bcfee:	589a      	ldr	r2, [r3, r2]
  2bcff0:	1c13      	adds	r3, r2, #0
  2bcff2:	3308      	adds	r3, #8
  2bcff4:	3270      	adds	r2, #112
  2bcff6:	6003      	str	r3, [r0, #0]
  2bcff8:	334c      	adds	r3, #76
  2bcffa:	6043      	str	r3, [r0, #4]
  2bcffc:	6082      	str	r2, [r0, #8]
  2bcffe:	3058      	adds	r0, #88
  2bd000:	f7c6 fde0 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2bd004:	1c20      	adds	r0, r4, #0
  2bd006:	f7fd fc1d 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bd00a:	1c20      	adds	r0, r4, #0
  2bd00c:	bd10      	pop	{r4, pc}
  2bd00e:	46c0      	nop			(mov r8, r8)
  2bd010:	003b6b98 	.word	0x003b6b98
  2bd014:	000011d8 	.word	0x000011d8
