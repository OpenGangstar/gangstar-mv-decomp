/* _ZN15ContactListenerD1Ev
 * ContactListener::~ContactListener()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60757
 * Address: 0x002a44ad  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactListener; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60757
 * Status: analysis listing
 */

002a44ac <_ZN15ContactListenerD1Ev>:
  2a44ac:	4b03      	ldr	r3, [pc, #12]	(2a44bc <_ZN15ContactListenerD1Ev+0x10>)
  2a44ae:	4a04      	ldr	r2, [pc, #16]	(2a44c0 <_ZN15ContactListenerD1Ev+0x14>)
  2a44b0:	447b      	add	r3, pc
  2a44b2:	589a      	ldr	r2, [r3, r2]
  2a44b4:	3208      	adds	r2, #8
  2a44b6:	6002      	str	r2, [r0, #0]
  2a44b8:	4770      	bx	lr
  2a44ba:	46c0      	nop			(mov r8, r8)
  2a44bc:	003cf6d4 	.word	0x003cf6d4
  2a44c0:	000025d0 	.word	0x000025d0
