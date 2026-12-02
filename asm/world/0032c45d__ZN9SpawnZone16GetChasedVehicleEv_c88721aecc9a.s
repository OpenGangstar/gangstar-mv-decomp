/* _ZN9SpawnZone16GetChasedVehicleEv
 * SpawnZone::GetChasedVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56356
 * Address: 0x0032c45d  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56356
 * Status: analysis listing
 */

0032c45c <_ZN9SpawnZone16GetChasedVehicleEv>:
  32c45c:	4b02      	ldr	r3, [pc, #8]	(32c468 <_ZN9SpawnZone16GetChasedVehicleEv+0xc>)
  32c45e:	4a03      	ldr	r2, [pc, #12]	(32c46c <_ZN9SpawnZone16GetChasedVehicleEv+0x10>)
  32c460:	447b      	add	r3, pc
  32c462:	589b      	ldr	r3, [r3, r2]
  32c464:	6818      	ldr	r0, [r3, #0]
  32c466:	4770      	bx	lr
  32c468:	00347724 	.word	0x00347724
  32c46c:	00002be4 	.word	0x00002be4
