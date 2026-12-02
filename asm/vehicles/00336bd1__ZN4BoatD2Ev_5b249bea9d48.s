/* _ZN4BoatD2Ev
 * Boat::~Boat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69060
 * Address: 0x00336bd1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69060
 * Status: analysis listing
 */

00336bd0 <_ZN4BoatD2Ev>:
  336bd0:	b510      	push	{r4, lr}
  336bd2:	4b07      	ldr	r3, [pc, #28]	(336bf0 <_ZN4BoatD2Ev+0x20>)
  336bd4:	4a07      	ldr	r2, [pc, #28]	(336bf4 <_ZN4BoatD2Ev+0x24>)
  336bd6:	1c04      	adds	r4, r0, #0
  336bd8:	447b      	add	r3, pc
  336bda:	589a      	ldr	r2, [r3, r2]
  336bdc:	1c13      	adds	r3, r2, #0
  336bde:	32a9      	adds	r2, #169
  336be0:	3308      	adds	r3, #8
  336be2:	32ff      	adds	r2, #255
  336be4:	6003      	str	r3, [r0, #0]
  336be6:	62c2      	str	r2, [r0, #44]
  336be8:	f016 fb1a 	bl	34d220 <_ZN7VehicleD2Ev>
  336bec:	1c20      	adds	r0, r4, #0
  336bee:	bd10      	pop	{r4, pc}
  336bf0:	0033cfac 	.word	0x0033cfac
  336bf4:	00003404 	.word	0x00003404
