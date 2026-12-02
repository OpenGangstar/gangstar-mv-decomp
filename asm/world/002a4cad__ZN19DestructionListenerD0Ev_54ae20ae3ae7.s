/* _ZN19DestructionListenerD0Ev
 * DestructionListener::~DestructionListener()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52382
 * Address: 0x002a4cad  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructionListener; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52382
 * Status: analysis listing
 */

002a4cac <_ZN19DestructionListenerD0Ev>:
  2a4cac:	b510      	push	{r4, lr}
  2a4cae:	4b05      	ldr	r3, [pc, #20]	(2a4cc4 <_ZN19DestructionListenerD0Ev+0x18>)
  2a4cb0:	4a05      	ldr	r2, [pc, #20]	(2a4cc8 <_ZN19DestructionListenerD0Ev+0x1c>)
  2a4cb2:	1c04      	adds	r4, r0, #0
  2a4cb4:	447b      	add	r3, pc
  2a4cb6:	589a      	ldr	r2, [r3, r2]
  2a4cb8:	3208      	adds	r2, #8
  2a4cba:	6002      	str	r2, [r0, #0]
  2a4cbc:	f7dc fbb2 	bl	281424 <_ZdlPv>
  2a4cc0:	1c20      	adds	r0, r4, #0
  2a4cc2:	bd10      	pop	{r4, pc}
  2a4cc4:	003ceed0 	.word	0x003ceed0
  2a4cc8:	0000081c 	.word	0x0000081c
