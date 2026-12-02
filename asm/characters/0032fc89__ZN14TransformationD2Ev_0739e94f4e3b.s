/* _ZN14TransformationD2Ev
 * Transformation::~Transformation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69504
 * Address: 0x0032fc89  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: Transformation.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69504
 * Status: analysis listing
 */

0032fc88 <_ZN14TransformationD2Ev>:
  32fc88:	b510      	push	{r4, lr}
  32fc8a:	4b05      	ldr	r3, [pc, #20]	(32fca0 <_ZN14TransformationD2Ev+0x18>)
  32fc8c:	4a05      	ldr	r2, [pc, #20]	(32fca4 <_ZN14TransformationD2Ev+0x1c>)
  32fc8e:	1c04      	adds	r4, r0, #0
  32fc90:	447b      	add	r3, pc
  32fc92:	589a      	ldr	r2, [r3, r2]
  32fc94:	3208      	adds	r2, #8
  32fc96:	6002      	str	r2, [r0, #0]
  32fc98:	f772 fb44 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  32fc9c:	1c20      	adds	r0, r4, #0
  32fc9e:	bd10      	pop	{r4, pc}
  32fca0:	00343ef4 	.word	0x00343ef4
  32fca4:	000006b0 	.word	0x000006b0
