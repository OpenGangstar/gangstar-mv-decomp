/* _ZN5WorldC2Ev
 * World::World()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56628
 * Address: 0x002b4499  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World
 * Source file candidate: World.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56628
 * Status: analysis listing
 */

002b4498 <_ZN5WorldC2Ev>:
  2b4498:	4b05      	ldr	r3, [pc, #20]	(2b44b0 <_ZN5WorldC2Ev+0x18>)
  2b449a:	4a06      	ldr	r2, [pc, #24]	(2b44b4 <_ZN5WorldC2Ev+0x1c>)
  2b449c:	447b      	add	r3, pc
  2b449e:	589a      	ldr	r2, [r3, r2]
  2b44a0:	2300      	movs	r3, #0
  2b44a2:	6083      	str	r3, [r0, #8]
  2b44a4:	3208      	adds	r2, #8
  2b44a6:	6002      	str	r2, [r0, #0]
  2b44a8:	60c3      	str	r3, [r0, #12]
  2b44aa:	6103      	str	r3, [r0, #16]
  2b44ac:	4770      	bx	lr
  2b44ae:	46c0      	nop			(mov r8, r8)
  2b44b0:	003bf6e8 	.word	0x003bf6e8
  2b44b4:	000009e4 	.word	0x000009e4
