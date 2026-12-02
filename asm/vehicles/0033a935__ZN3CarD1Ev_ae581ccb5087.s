/* _ZN3CarD1Ev
 * Car::~Car()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63207
 * Address: 0x0033a935  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63207
 * Status: analysis listing
 */

0033a934 <_ZN3CarD1Ev>:
  33a934:	b510      	push	{r4, lr}
  33a936:	4b07      	ldr	r3, [pc, #28]	(33a954 <_ZN3CarD1Ev+0x20>)
  33a938:	4a07      	ldr	r2, [pc, #28]	(33a958 <_ZN3CarD1Ev+0x24>)
  33a93a:	1c04      	adds	r4, r0, #0
  33a93c:	447b      	add	r3, pc
  33a93e:	589a      	ldr	r2, [r3, r2]
  33a940:	1c13      	adds	r3, r2, #0
  33a942:	32a5      	adds	r2, #165
  33a944:	3308      	adds	r3, #8
  33a946:	32ff      	adds	r2, #255
  33a948:	6003      	str	r3, [r0, #0]
  33a94a:	62c2      	str	r2, [r0, #44]
  33a94c:	f012 fc68 	bl	34d220 <_ZN7VehicleD2Ev>
  33a950:	1c20      	adds	r0, r4, #0
  33a952:	bd10      	pop	{r4, pc}
  33a954:	00339248 	.word	0x00339248
  33a958:	00001690 	.word	0x00001690
