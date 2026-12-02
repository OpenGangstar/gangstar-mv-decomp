/* _ZN4MotoD1Ev
 * Moto::~Moto()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58159
 * Address: 0x00343ed5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58159
 * Status: analysis listing
 */

00343ed4 <_ZN4MotoD1Ev>:
  343ed4:	b510      	push	{r4, lr}
  343ed6:	4b07      	ldr	r3, [pc, #28]	(343ef4 <_ZN4MotoD1Ev+0x20>)
  343ed8:	4a07      	ldr	r2, [pc, #28]	(343ef8 <_ZN4MotoD1Ev+0x24>)
  343eda:	1c04      	adds	r4, r0, #0
  343edc:	447b      	add	r3, pc
  343ede:	589a      	ldr	r2, [r3, r2]
  343ee0:	1c13      	adds	r3, r2, #0
  343ee2:	32a9      	adds	r2, #169
  343ee4:	3308      	adds	r3, #8
  343ee6:	32ff      	adds	r2, #255
  343ee8:	6003      	str	r3, [r0, #0]
  343eea:	62c2      	str	r2, [r0, #44]
  343eec:	f009 f998 	bl	34d220 <_ZN7VehicleD2Ev>
  343ef0:	1c20      	adds	r0, r4, #0
  343ef2:	bd10      	pop	{r4, pc}
  343ef4:	0032fca8 	.word	0x0032fca8
  343ef8:	000026f0 	.word	0x000026f0
