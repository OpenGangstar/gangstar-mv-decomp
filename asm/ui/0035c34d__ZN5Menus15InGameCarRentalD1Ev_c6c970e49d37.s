/* _ZN5Menus15InGameCarRentalD1Ev
 * Menus::InGameCarRental::~InGameCarRental()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69820
 * Address: 0x0035c34d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69820
 * Status: analysis listing
 */

0035c34c <_ZN5Menus15InGameCarRentalD1Ev>:
  35c34c:	b510      	push	{r4, lr}
  35c34e:	4b05      	ldr	r3, [pc, #20]	(35c364 <_ZN5Menus15InGameCarRentalD1Ev+0x18>)
  35c350:	4a05      	ldr	r2, [pc, #20]	(35c368 <_ZN5Menus15InGameCarRentalD1Ev+0x1c>)
  35c352:	1c04      	adds	r4, r0, #0
  35c354:	447b      	add	r3, pc
  35c356:	589a      	ldr	r2, [r3, r2]
  35c358:	3208      	adds	r2, #8
  35c35a:	6002      	str	r2, [r0, #0]
  35c35c:	f7ff ff18 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c360:	1c20      	adds	r0, r4, #0
  35c362:	bd10      	pop	{r4, pc}
  35c364:	00317830 	.word	0x00317830
  35c368:	000032c4 	.word	0x000032c4
