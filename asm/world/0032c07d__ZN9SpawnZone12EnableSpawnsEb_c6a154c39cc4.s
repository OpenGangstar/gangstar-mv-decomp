/* _ZN9SpawnZone12EnableSpawnsEb
 * SpawnZone::EnableSpawns(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61900
 * Address: 0x0032c07d  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61900
 * Status: analysis listing
 */

0032c07c <_ZN9SpawnZone12EnableSpawnsEb>:
  32c07c:	4b02      	ldr	r3, [pc, #8]	(32c088 <_ZN9SpawnZone12EnableSpawnsEb+0xc>)
  32c07e:	4a03      	ldr	r2, [pc, #12]	(32c08c <_ZN9SpawnZone12EnableSpawnsEb+0x10>)
  32c080:	447b      	add	r3, pc
  32c082:	589b      	ldr	r3, [r3, r2]
  32c084:	7018      	strb	r0, [r3, #0]
  32c086:	4770      	bx	lr
  32c088:	00347b04 	.word	0x00347b04
  32c08c:	00003230 	.word	0x00003230
