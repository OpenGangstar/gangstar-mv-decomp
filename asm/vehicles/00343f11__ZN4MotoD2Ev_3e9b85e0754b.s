/* _ZN4MotoD2Ev
 * Moto::~Moto()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60677
 * Address: 0x00343f11  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60677
 * Status: analysis listing
 */

00343f10 <_ZN4MotoD2Ev>:
  343f10:	b510      	push	{r4, lr}
  343f12:	4b07      	ldr	r3, [pc, #28]	(343f30 <_ZN4MotoD2Ev+0x20>)
  343f14:	4a07      	ldr	r2, [pc, #28]	(343f34 <_ZN4MotoD2Ev+0x24>)
  343f16:	1c04      	adds	r4, r0, #0
  343f18:	447b      	add	r3, pc
  343f1a:	589a      	ldr	r2, [r3, r2]
  343f1c:	1c13      	adds	r3, r2, #0
  343f1e:	32a9      	adds	r2, #169
  343f20:	3308      	adds	r3, #8
  343f22:	32ff      	adds	r2, #255
  343f24:	6003      	str	r3, [r0, #0]
  343f26:	62c2      	str	r2, [r0, #44]
  343f28:	f009 f97a 	bl	34d220 <_ZN7VehicleD2Ev>
  343f2c:	1c20      	adds	r0, r4, #0
  343f2e:	bd10      	pop	{r4, pc}
  343f30:	0032fc6c 	.word	0x0032fc6c
  343f34:	000026f0 	.word	0x000026f0
