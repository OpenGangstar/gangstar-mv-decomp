/* _ZN13ContactFilterD0Ev
 * ContactFilter::~ContactFilter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60241
 * Address: 0x002a4c8d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactFilter; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60241
 * Status: analysis listing
 */

002a4c8c <_ZN13ContactFilterD0Ev>:
  2a4c8c:	b510      	push	{r4, lr}
  2a4c8e:	4b05      	ldr	r3, [pc, #20]	(2a4ca4 <_ZN13ContactFilterD0Ev+0x18>)
  2a4c90:	4a05      	ldr	r2, [pc, #20]	(2a4ca8 <_ZN13ContactFilterD0Ev+0x1c>)
  2a4c92:	1c04      	adds	r4, r0, #0
  2a4c94:	447b      	add	r3, pc
  2a4c96:	589a      	ldr	r2, [r3, r2]
  2a4c98:	3208      	adds	r2, #8
  2a4c9a:	6002      	str	r2, [r0, #0]
  2a4c9c:	f7dc fbc2 	bl	281424 <_ZdlPv>
  2a4ca0:	1c20      	adds	r0, r4, #0
  2a4ca2:	bd10      	pop	{r4, pc}
  2a4ca4:	003ceef0 	.word	0x003ceef0
  2a4ca8:	000017d8 	.word	0x000017d8
