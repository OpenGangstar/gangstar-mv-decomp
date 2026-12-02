/* _ZN5WorldC1Ev
 * World::World()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61519
 * Address: 0x002b44b9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World
 * Source file candidate: World.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61519
 * Status: analysis listing
 */

002b44b8 <_ZN5WorldC1Ev>:
  2b44b8:	4b05      	ldr	r3, [pc, #20]	(2b44d0 <_ZN5WorldC1Ev+0x18>)
  2b44ba:	4a06      	ldr	r2, [pc, #24]	(2b44d4 <_ZN5WorldC1Ev+0x1c>)
  2b44bc:	447b      	add	r3, pc
  2b44be:	589a      	ldr	r2, [r3, r2]
  2b44c0:	2300      	movs	r3, #0
  2b44c2:	6083      	str	r3, [r0, #8]
  2b44c4:	3208      	adds	r2, #8
  2b44c6:	6002      	str	r2, [r0, #0]
  2b44c8:	60c3      	str	r3, [r0, #12]
  2b44ca:	6103      	str	r3, [r0, #16]
  2b44cc:	4770      	bx	lr
  2b44ce:	46c0      	nop			(mov r8, r8)
  2b44d0:	003bf6c8 	.word	0x003bf6c8
  2b44d4:	000009e4 	.word	0x000009e4
