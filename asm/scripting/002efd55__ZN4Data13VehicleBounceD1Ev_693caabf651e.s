/* _ZN4Data13VehicleBounceD1Ev
 * Data::VehicleBounce::~VehicleBounce()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58848
 * Address: 0x002efd55  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleBounce
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58848
 * Status: analysis listing
 */

002efd54 <_ZN4Data13VehicleBounceD1Ev>:
  2efd54:	b510      	push	{r4, lr}
  2efd56:	4b07      	ldr	r3, [pc, #28]	(2efd74 <_ZN4Data13VehicleBounceD1Ev+0x20>)
  2efd58:	4a07      	ldr	r2, [pc, #28]	(2efd78 <_ZN4Data13VehicleBounceD1Ev+0x24>)
  2efd5a:	1c04      	adds	r4, r0, #0
  2efd5c:	447b      	add	r3, pc
  2efd5e:	589a      	ldr	r2, [r3, r2]
  2efd60:	3208      	adds	r2, #8
  2efd62:	6002      	str	r2, [r0, #0]
  2efd64:	6940      	ldr	r0, [r0, #20]
  2efd66:	2800      	cmp	r0, #0
  2efd68:	d001      	beq.n	2efd6e <_ZN4Data13VehicleBounceD1Ev+0x1a>
  2efd6a:	f791 fb55 	bl	281418 <_ZdaPv>
  2efd6e:	1c20      	adds	r0, r4, #0
  2efd70:	bd10      	pop	{r4, pc}
  2efd72:	46c0      	nop			(mov r8, r8)
  2efd74:	00383e28 	.word	0x00383e28
  2efd78:	00001e6c 	.word	0x00001e6c
