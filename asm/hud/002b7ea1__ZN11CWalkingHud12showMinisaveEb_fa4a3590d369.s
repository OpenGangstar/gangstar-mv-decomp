/* _ZN11CWalkingHud12showMinisaveEb
 * CWalkingHud::showMinisave(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57564
 * Address: 0x002b7ea1  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57564
 * Status: analysis listing
 */

002b7ea0 <_ZN11CWalkingHud12showMinisaveEb>:
  2b7ea0:	b510      	push	{r4, lr}
  2b7ea2:	1c04      	adds	r4, r0, #0
  2b7ea4:	2900      	cmp	r1, #0
  2b7ea6:	d009      	beq.n	2b7ebc <_ZN11CWalkingHud12showMinisaveEb+0x1c>
  2b7ea8:	6803      	ldr	r3, [r0, #0]
  2b7eaa:	689b      	ldr	r3, [r3, #8]
  2b7eac:	4798      	blx	r3
  2b7eae:	2800      	cmp	r0, #0
  2b7eb0:	d10e      	bne.n	2b7ed0 <_ZN11CWalkingHud12showMinisaveEb+0x30>
  2b7eb2:	68e2      	ldr	r2, [r4, #12]
  2b7eb4:	2301      	movs	r3, #1
  2b7eb6:	4313      	orrs	r3, r2
  2b7eb8:	60e3      	str	r3, [r4, #12]
  2b7eba:	bd10      	pop	{r4, pc}
  2b7ebc:	6903      	ldr	r3, [r0, #16]
  2b7ebe:	6fd8      	ldr	r0, [r3, #124]
  2b7ec0:	6803      	ldr	r3, [r0, #0]
  2b7ec2:	68db      	ldr	r3, [r3, #12]
  2b7ec4:	4798      	blx	r3
  2b7ec6:	68e3      	ldr	r3, [r4, #12]
  2b7ec8:	2201      	movs	r2, #1
  2b7eca:	4393      	bics	r3, r2
  2b7ecc:	60e3      	str	r3, [r4, #12]
  2b7ece:	e7f4      	b.n	2b7eba <_ZN11CWalkingHud12showMinisaveEb+0x1a>
  2b7ed0:	6923      	ldr	r3, [r4, #16]
  2b7ed2:	6fd8      	ldr	r0, [r3, #124]
  2b7ed4:	6803      	ldr	r3, [r0, #0]
  2b7ed6:	691b      	ldr	r3, [r3, #16]
  2b7ed8:	4798      	blx	r3
  2b7eda:	e7ea      	b.n	2b7eb2 <_ZN11CWalkingHud12showMinisaveEb+0x12>
