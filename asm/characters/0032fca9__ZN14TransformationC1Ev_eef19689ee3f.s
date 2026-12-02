/* _ZN14TransformationC1Ev
 * Transformation::Transformation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56307
 * Address: 0x0032fca9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: Transformation.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56307
 * Status: analysis listing
 */

0032fca8 <_ZN14TransformationC1Ev>:
  32fca8:	b570      	push	{r4, r5, r6, lr}
  32fcaa:	4d0a      	ldr	r5, [pc, #40]	(32fcd4 <_ZN14TransformationC1Ev+0x2c>)
  32fcac:	1c04      	adds	r4, r0, #0
  32fcae:	f76f fcb1 	bl	29f614 <_ZN11LevelObjectC2Ev>
  32fcb2:	4b09      	ldr	r3, [pc, #36]	(32fcd8 <_ZN14TransformationC1Ev+0x30>)
  32fcb4:	447d      	add	r5, pc
  32fcb6:	1c20      	adds	r0, r4, #0
  32fcb8:	58eb      	ldr	r3, [r5, r3]
  32fcba:	3308      	adds	r3, #8
  32fcbc:	6023      	str	r3, [r4, #0]
  32fcbe:	2300      	movs	r3, #0
  32fcc0:	62e3      	str	r3, [r4, #44]
  32fcc2:	6323      	str	r3, [r4, #48]
  32fcc4:	6363      	str	r3, [r4, #52]
  32fcc6:	63a3      	str	r3, [r4, #56]
  32fcc8:	63e3      	str	r3, [r4, #60]
  32fcca:	6423      	str	r3, [r4, #64]
  32fccc:	23fe      	movs	r3, #254
  32fcce:	059b      	lsls	r3, r3, #22
  32fcd0:	6463      	str	r3, [r4, #68]
  32fcd2:	bd70      	pop	{r4, r5, r6, pc}
  32fcd4:	00343ed0 	.word	0x00343ed0
  32fcd8:	000006b0 	.word	0x000006b0
