/* _ZN16CCustomIrrFactorD0Ev
 * CCustomIrrFactor::~CCustomIrrFactor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70258
 * Address: 0x002d6b05  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomIrrFactor
 * Source file candidate: CCustomIrrFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70258
 * Status: analysis listing
 */

002d6b04 <_ZN16CCustomIrrFactorD0Ev>:
  2d6b04:	b510      	push	{r4, lr}
  2d6b06:	4b07      	ldr	r3, [pc, #28]	(2d6b24 <_ZN16CCustomIrrFactorD0Ev+0x20>)
  2d6b08:	4a07      	ldr	r2, [pc, #28]	(2d6b28 <_ZN16CCustomIrrFactorD0Ev+0x24>)
  2d6b0a:	1c04      	adds	r4, r0, #0
  2d6b0c:	447b      	add	r3, pc
  2d6b0e:	589a      	ldr	r2, [r3, r2]
  2d6b10:	3208      	adds	r2, #8
  2d6b12:	6002      	str	r2, [r0, #0]
  2d6b14:	f102 ffd8 	bl	3d9ac8 <_ZN6glitch11CIrrFactoryD2Ev>
  2d6b18:	1c20      	adds	r0, r4, #0
  2d6b1a:	f7aa fc83 	bl	281424 <_ZdlPv>
  2d6b1e:	1c20      	adds	r0, r4, #0
  2d6b20:	bd10      	pop	{r4, pc}
  2d6b22:	46c0      	nop			(mov r8, r8)
  2d6b24:	0039d078 	.word	0x0039d078
  2d6b28:	00001e28 	.word	0x00001e28
