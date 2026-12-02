/* _ZN7Vehicle20getSpawnInitialSpeedEi
 * Vehicle::getSpawnInitialSpeed(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70453
 * Address: 0x003464dd  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70453
 * Status: analysis listing
 */

003464dc <_ZN7Vehicle20getSpawnInitialSpeedEi>:
  3464dc:	2801      	cmp	r0, #1
  3464de:	dd01      	ble.n	3464e4 <_ZN7Vehicle20getSpawnInitialSpeedEi+0x8>
  3464e0:	4802      	ldr	r0, [pc, #8]	(3464ec <_ZN7Vehicle20getSpawnInitialSpeedEi+0x10>)
  3464e2:	4770      	bx	lr
  3464e4:	2082      	movs	r0, #130
  3464e6:	05c0      	lsls	r0, r0, #23
  3464e8:	e7fb      	b.n	3464e2 <_ZN7Vehicle20getSpawnInitialSpeedEi+0x6>
  3464ea:	46c0      	nop			(mov r8, r8)
  3464ec:	41a00000 	.word	0x41a00000
