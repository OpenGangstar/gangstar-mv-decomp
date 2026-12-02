/* _ZN3CarD2Ev
 * Car::~Car()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54312
 * Address: 0x0033a971  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54312
 * Status: analysis listing
 */

0033a970 <_ZN3CarD2Ev>:
  33a970:	b510      	push	{r4, lr}
  33a972:	4b07      	ldr	r3, [pc, #28]	(33a990 <_ZN3CarD2Ev+0x20>)
  33a974:	4a07      	ldr	r2, [pc, #28]	(33a994 <_ZN3CarD2Ev+0x24>)
  33a976:	1c04      	adds	r4, r0, #0
  33a978:	447b      	add	r3, pc
  33a97a:	589a      	ldr	r2, [r3, r2]
  33a97c:	1c13      	adds	r3, r2, #0
  33a97e:	32a5      	adds	r2, #165
  33a980:	3308      	adds	r3, #8
  33a982:	32ff      	adds	r2, #255
  33a984:	6003      	str	r3, [r0, #0]
  33a986:	62c2      	str	r2, [r0, #44]
  33a988:	f012 fc4a 	bl	34d220 <_ZN7VehicleD2Ev>
  33a98c:	1c20      	adds	r0, r4, #0
  33a98e:	bd10      	pop	{r4, pc}
  33a990:	0033920c 	.word	0x0033920c
  33a994:	00001690 	.word	0x00001690
