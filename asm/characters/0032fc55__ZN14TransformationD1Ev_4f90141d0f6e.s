/* _ZN14TransformationD1Ev
 * Transformation::~Transformation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47930
 * Address: 0x0032fc55  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: Transformation.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47930
 * Status: analysis listing
 */

0032fc54 <_ZN14TransformationD1Ev>:
  32fc54:	b510      	push	{r4, lr}
  32fc56:	4b05      	ldr	r3, [pc, #20]	(32fc6c <_ZN14TransformationD1Ev+0x18>)
  32fc58:	4a05      	ldr	r2, [pc, #20]	(32fc70 <_ZN14TransformationD1Ev+0x1c>)
  32fc5a:	1c04      	adds	r4, r0, #0
  32fc5c:	447b      	add	r3, pc
  32fc5e:	589a      	ldr	r2, [r3, r2]
  32fc60:	3208      	adds	r2, #8
  32fc62:	6002      	str	r2, [r0, #0]
  32fc64:	f772 fb5e 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  32fc68:	1c20      	adds	r0, r4, #0
  32fc6a:	bd10      	pop	{r4, pc}
  32fc6c:	00343f28 	.word	0x00343f28
  32fc70:	000006b0 	.word	0x000006b0
