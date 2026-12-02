/* _ZN5Menus16ServiceCarRentalD1Ev
 * Menus::ServiceCarRental::~ServiceCarRental()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71501
 * Address: 0x0035c32d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71501
 * Status: analysis listing
 */

0035c32c <_ZN5Menus16ServiceCarRentalD1Ev>:
  35c32c:	b510      	push	{r4, lr}
  35c32e:	4b05      	ldr	r3, [pc, #20]	(35c344 <_ZN5Menus16ServiceCarRentalD1Ev+0x18>)
  35c330:	4a05      	ldr	r2, [pc, #20]	(35c348 <_ZN5Menus16ServiceCarRentalD1Ev+0x1c>)
  35c332:	1c04      	adds	r4, r0, #0
  35c334:	447b      	add	r3, pc
  35c336:	589a      	ldr	r2, [r3, r2]
  35c338:	3208      	adds	r2, #8
  35c33a:	6002      	str	r2, [r0, #0]
  35c33c:	f7ff ff28 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c340:	1c20      	adds	r0, r4, #0
  35c342:	bd10      	pop	{r4, pc}
  35c344:	00317850 	.word	0x00317850
  35c348:	000032c4 	.word	0x000032c4
