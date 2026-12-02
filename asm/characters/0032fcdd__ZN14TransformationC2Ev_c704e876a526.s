/* _ZN14TransformationC2Ev
 * Transformation::Transformation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71563
 * Address: 0x0032fcdd  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: Transformation.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71563
 * Status: analysis listing
 */

0032fcdc <_ZN14TransformationC2Ev>:
  32fcdc:	b570      	push	{r4, r5, r6, lr}
  32fcde:	4d0a      	ldr	r5, [pc, #40]	(32fd08 <_ZN14TransformationC2Ev+0x2c>)
  32fce0:	1c04      	adds	r4, r0, #0
  32fce2:	f76f fc97 	bl	29f614 <_ZN11LevelObjectC2Ev>
  32fce6:	4b09      	ldr	r3, [pc, #36]	(32fd0c <_ZN14TransformationC2Ev+0x30>)
  32fce8:	447d      	add	r5, pc
  32fcea:	1c20      	adds	r0, r4, #0
  32fcec:	58eb      	ldr	r3, [r5, r3]
  32fcee:	3308      	adds	r3, #8
  32fcf0:	6023      	str	r3, [r4, #0]
  32fcf2:	2300      	movs	r3, #0
  32fcf4:	62e3      	str	r3, [r4, #44]
  32fcf6:	6323      	str	r3, [r4, #48]
  32fcf8:	6363      	str	r3, [r4, #52]
  32fcfa:	63a3      	str	r3, [r4, #56]
  32fcfc:	63e3      	str	r3, [r4, #60]
  32fcfe:	6423      	str	r3, [r4, #64]
  32fd00:	23fe      	movs	r3, #254
  32fd02:	059b      	lsls	r3, r3, #22
  32fd04:	6463      	str	r3, [r4, #68]
  32fd06:	bd70      	pop	{r4, r5, r6, pc}
  32fd08:	00343e9c 	.word	0x00343e9c
  32fd0c:	000006b0 	.word	0x000006b0
