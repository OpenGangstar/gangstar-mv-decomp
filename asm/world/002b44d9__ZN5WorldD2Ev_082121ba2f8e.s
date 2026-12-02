/* _ZN5WorldD2Ev
 * World::~World()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70574
 * Address: 0x002b44d9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World
 * Source file candidate: World.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70574
 * Status: analysis listing
 */

002b44d8 <_ZN5WorldD2Ev>:
  2b44d8:	4b03      	ldr	r3, [pc, #12]	(2b44e8 <_ZN5WorldD2Ev+0x10>)
  2b44da:	4a04      	ldr	r2, [pc, #16]	(2b44ec <_ZN5WorldD2Ev+0x14>)
  2b44dc:	447b      	add	r3, pc
  2b44de:	589a      	ldr	r2, [r3, r2]
  2b44e0:	3208      	adds	r2, #8
  2b44e2:	6002      	str	r2, [r0, #0]
  2b44e4:	4770      	bx	lr
  2b44e6:	46c0      	nop			(mov r8, r8)
  2b44e8:	003bf6a8 	.word	0x003bf6a8
  2b44ec:	000009e4 	.word	0x000009e4
