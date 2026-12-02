/* _ZN19DestructionListenerD1Ev
 * DestructionListener::~DestructionListener()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47541
 * Address: 0x002a44dd  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructionListener; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47541
 * Status: analysis listing
 */

002a44dc <_ZN19DestructionListenerD1Ev>:
  2a44dc:	4b03      	ldr	r3, [pc, #12]	(2a44ec <_ZN19DestructionListenerD1Ev+0x10>)
  2a44de:	4a04      	ldr	r2, [pc, #16]	(2a44f0 <_ZN19DestructionListenerD1Ev+0x14>)
  2a44e0:	447b      	add	r3, pc
  2a44e2:	589a      	ldr	r2, [r3, r2]
  2a44e4:	3208      	adds	r2, #8
  2a44e6:	6002      	str	r2, [r0, #0]
  2a44e8:	4770      	bx	lr
  2a44ea:	46c0      	nop			(mov r8, r8)
  2a44ec:	003cf6a4 	.word	0x003cf6a4
  2a44f0:	0000081c 	.word	0x0000081c
