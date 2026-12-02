/* _ZN9SpawnZone16SetChasedVehicleEP7Vehicle
 * SpawnZone::SetChasedVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72137
 * Address: 0x0032c449  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72137
 * Status: analysis listing
 */

0032c448 <_ZN9SpawnZone16SetChasedVehicleEP7Vehicle>:
  32c448:	4b02      	ldr	r3, [pc, #8]	(32c454 <_ZN9SpawnZone16SetChasedVehicleEP7Vehicle+0xc>)
  32c44a:	4a03      	ldr	r2, [pc, #12]	(32c458 <_ZN9SpawnZone16SetChasedVehicleEP7Vehicle+0x10>)
  32c44c:	447b      	add	r3, pc
  32c44e:	589b      	ldr	r3, [r3, r2]
  32c450:	6018      	str	r0, [r3, #0]
  32c452:	4770      	bx	lr
  32c454:	00347738 	.word	0x00347738
  32c458:	00002be4 	.word	0x00002be4
