/* _ZN16CCustomIrrFactorD1Ev
 * CCustomIrrFactor::~CCustomIrrFactor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64082
 * Address: 0x002d6865  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomIrrFactor
 * Source file candidate: CCustomIrrFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64082
 * Status: analysis listing
 */

002d6864 <_ZN16CCustomIrrFactorD1Ev>:
  2d6864:	b510      	push	{r4, lr}
  2d6866:	4b05      	ldr	r3, [pc, #20]	(2d687c <_ZN16CCustomIrrFactorD1Ev+0x18>)
  2d6868:	4a05      	ldr	r2, [pc, #20]	(2d6880 <_ZN16CCustomIrrFactorD1Ev+0x1c>)
  2d686a:	1c04      	adds	r4, r0, #0
  2d686c:	447b      	add	r3, pc
  2d686e:	589a      	ldr	r2, [r3, r2]
  2d6870:	3208      	adds	r2, #8
  2d6872:	6002      	str	r2, [r0, #0]
  2d6874:	f103 f928 	bl	3d9ac8 <_ZN6glitch11CIrrFactoryD2Ev>
  2d6878:	1c20      	adds	r0, r4, #0
  2d687a:	bd10      	pop	{r4, pc}
  2d687c:	0039d318 	.word	0x0039d318
  2d6880:	00001e28 	.word	0x00001e28
