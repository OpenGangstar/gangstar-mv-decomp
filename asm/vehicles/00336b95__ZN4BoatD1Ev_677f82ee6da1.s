/* _ZN4BoatD1Ev
 * Boat::~Boat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50496
 * Address: 0x00336b95  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50496
 * Status: analysis listing
 */

00336b94 <_ZN4BoatD1Ev>:
  336b94:	b510      	push	{r4, lr}
  336b96:	4b07      	ldr	r3, [pc, #28]	(336bb4 <_ZN4BoatD1Ev+0x20>)
  336b98:	4a07      	ldr	r2, [pc, #28]	(336bb8 <_ZN4BoatD1Ev+0x24>)
  336b9a:	1c04      	adds	r4, r0, #0
  336b9c:	447b      	add	r3, pc
  336b9e:	589a      	ldr	r2, [r3, r2]
  336ba0:	1c13      	adds	r3, r2, #0
  336ba2:	32a9      	adds	r2, #169
  336ba4:	3308      	adds	r3, #8
  336ba6:	32ff      	adds	r2, #255
  336ba8:	6003      	str	r3, [r0, #0]
  336baa:	62c2      	str	r2, [r0, #44]
  336bac:	f016 fb38 	bl	34d220 <_ZN7VehicleD2Ev>
  336bb0:	1c20      	adds	r0, r4, #0
  336bb2:	bd10      	pop	{r4, pc}
  336bb4:	0033cfe8 	.word	0x0033cfe8
  336bb8:	00003404 	.word	0x00003404
