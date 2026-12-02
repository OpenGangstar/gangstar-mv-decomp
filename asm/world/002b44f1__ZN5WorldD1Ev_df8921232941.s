/* _ZN5WorldD1Ev
 * World::~World()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59379
 * Address: 0x002b44f1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World
 * Source file candidate: World.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59379
 * Status: analysis listing
 */

002b44f0 <_ZN5WorldD1Ev>:
  2b44f0:	4b03      	ldr	r3, [pc, #12]	(2b4500 <_ZN5WorldD1Ev+0x10>)
  2b44f2:	4a04      	ldr	r2, [pc, #16]	(2b4504 <_ZN5WorldD1Ev+0x14>)
  2b44f4:	447b      	add	r3, pc
  2b44f6:	589a      	ldr	r2, [r3, r2]
  2b44f8:	3208      	adds	r2, #8
  2b44fa:	6002      	str	r2, [r0, #0]
  2b44fc:	4770      	bx	lr
  2b44fe:	46c0      	nop			(mov r8, r8)
  2b4500:	003bf690 	.word	0x003bf690
  2b4504:	000009e4 	.word	0x000009e4
