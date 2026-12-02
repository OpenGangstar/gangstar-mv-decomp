/* _ZN10HelicopterD2Ev
 * Helicopter::~Helicopter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50794
 * Address: 0x003409a5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50794
 * Status: analysis listing
 */

003409a4 <_ZN10HelicopterD2Ev>:
  3409a4:	b510      	push	{r4, lr}
  3409a6:	4b07      	ldr	r3, [pc, #28]	(3409c4 <_ZN10HelicopterD2Ev+0x20>)
  3409a8:	4a07      	ldr	r2, [pc, #28]	(3409c8 <_ZN10HelicopterD2Ev+0x24>)
  3409aa:	1c04      	adds	r4, r0, #0
  3409ac:	447b      	add	r3, pc
  3409ae:	589a      	ldr	r2, [r3, r2]
  3409b0:	1c13      	adds	r3, r2, #0
  3409b2:	32a9      	adds	r2, #169
  3409b4:	3308      	adds	r3, #8
  3409b6:	32ff      	adds	r2, #255
  3409b8:	6003      	str	r3, [r0, #0]
  3409ba:	62c2      	str	r2, [r0, #44]
  3409bc:	f00c fc30 	bl	34d220 <_ZN7VehicleD2Ev>
  3409c0:	1c20      	adds	r0, r4, #0
  3409c2:	bd10      	pop	{r4, pc}
  3409c4:	003331d8 	.word	0x003331d8
  3409c8:	00000878 	.word	0x00000878
