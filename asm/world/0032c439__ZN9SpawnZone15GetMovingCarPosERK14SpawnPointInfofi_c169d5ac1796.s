/* _ZN9SpawnZone15GetMovingCarPosERK14SpawnPointInfofi
 * SpawnZone::GetMovingCarPos(SpawnPointInfo const&, float, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68289
 * Address: 0x0032c439  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68289
 * Status: analysis listing
 */

0032c438 <_ZN9SpawnZone15GetMovingCarPosERK14SpawnPointInfofi>:
  32c438:	6893      	ldr	r3, [r2, #8]
  32c43a:	6003      	str	r3, [r0, #0]
  32c43c:	68d3      	ldr	r3, [r2, #12]
  32c43e:	6043      	str	r3, [r0, #4]
  32c440:	6913      	ldr	r3, [r2, #16]
  32c442:	6083      	str	r3, [r0, #8]
  32c444:	4770      	bx	lr
