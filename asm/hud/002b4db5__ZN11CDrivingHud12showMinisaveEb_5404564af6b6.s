/* _ZN11CDrivingHud12showMinisaveEb
 * CDrivingHud::showMinisave(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53362
 * Address: 0x002b4db5  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: CDrivingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53362
 * Status: analysis listing
 */

002b4db4 <_ZN11CDrivingHud12showMinisaveEb>:
  2b4db4:	b510      	push	{r4, lr}
  2b4db6:	1c04      	adds	r4, r0, #0
  2b4db8:	2900      	cmp	r1, #0
  2b4dba:	d009      	beq.n	2b4dd0 <_ZN11CDrivingHud12showMinisaveEb+0x1c>
  2b4dbc:	6803      	ldr	r3, [r0, #0]
  2b4dbe:	689b      	ldr	r3, [r3, #8]
  2b4dc0:	4798      	blx	r3
  2b4dc2:	2800      	cmp	r0, #0
  2b4dc4:	d10e      	bne.n	2b4de4 <_ZN11CDrivingHud12showMinisaveEb+0x30>
  2b4dc6:	68e2      	ldr	r2, [r4, #12]
  2b4dc8:	2301      	movs	r3, #1
  2b4dca:	4313      	orrs	r3, r2
  2b4dcc:	60e3      	str	r3, [r4, #12]
  2b4dce:	bd10      	pop	{r4, pc}
  2b4dd0:	6903      	ldr	r3, [r0, #16]
  2b4dd2:	6fd8      	ldr	r0, [r3, #124]
  2b4dd4:	6803      	ldr	r3, [r0, #0]
  2b4dd6:	68db      	ldr	r3, [r3, #12]
  2b4dd8:	4798      	blx	r3
  2b4dda:	68e3      	ldr	r3, [r4, #12]
  2b4ddc:	2201      	movs	r2, #1
  2b4dde:	4393      	bics	r3, r2
  2b4de0:	60e3      	str	r3, [r4, #12]
  2b4de2:	e7f4      	b.n	2b4dce <_ZN11CDrivingHud12showMinisaveEb+0x1a>
  2b4de4:	6923      	ldr	r3, [r4, #16]
  2b4de6:	6fd8      	ldr	r0, [r3, #124]
  2b4de8:	6803      	ldr	r3, [r0, #0]
  2b4dea:	691b      	ldr	r3, [r3, #16]
  2b4dec:	4798      	blx	r3
  2b4dee:	e7ea      	b.n	2b4dc6 <_ZN11CDrivingHud12showMinisaveEb+0x12>
