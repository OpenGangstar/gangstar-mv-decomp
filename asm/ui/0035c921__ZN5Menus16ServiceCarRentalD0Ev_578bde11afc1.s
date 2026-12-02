/* _ZN5Menus16ServiceCarRentalD0Ev
 * Menus::ServiceCarRental::~ServiceCarRental()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66420
 * Address: 0x0035c921  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66420
 * Status: analysis listing
 */

0035c920 <_ZN5Menus16ServiceCarRentalD0Ev>:
  35c920:	b510      	push	{r4, lr}
  35c922:	4b07      	ldr	r3, [pc, #28]	(35c940 <_ZN5Menus16ServiceCarRentalD0Ev+0x20>)
  35c924:	4a07      	ldr	r2, [pc, #28]	(35c944 <_ZN5Menus16ServiceCarRentalD0Ev+0x24>)
  35c926:	1c04      	adds	r4, r0, #0
  35c928:	447b      	add	r3, pc
  35c92a:	589a      	ldr	r2, [r3, r2]
  35c92c:	3208      	adds	r2, #8
  35c92e:	6002      	str	r2, [r0, #0]
  35c930:	f7ff fc2e 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c934:	1c20      	adds	r0, r4, #0
  35c936:	f724 fd75 	bl	281424 <_ZdlPv>
  35c93a:	1c20      	adds	r0, r4, #0
  35c93c:	bd10      	pop	{r4, pc}
  35c93e:	46c0      	nop			(mov r8, r8)
  35c940:	0031725c 	.word	0x0031725c
  35c944:	000032c4 	.word	0x000032c4
