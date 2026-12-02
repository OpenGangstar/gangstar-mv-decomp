/* _ZNK10SpawnPoint19GetInnerSpawnCenterEv
 * SpawnPoint::GetInnerSpawnCenter() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55050
 * Address: 0x0032bffd  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55050
 * Status: analysis listing
 */

0032bffc <_ZNK10SpawnPoint19GetInnerSpawnCenterEv>:
  32bffc:	4b0c      	ldr	r3, [pc, #48]	(32c030 <_ZNK10SpawnPoint19GetInnerSpawnCenterEv+0x34>)
  32bffe:	4a0d      	ldr	r2, [pc, #52]	(32c034 <_ZNK10SpawnPoint19GetInnerSpawnCenterEv+0x38>)
  32c000:	212c      	movs	r1, #44
  32c002:	447b      	add	r3, pc
  32c004:	5c41      	ldrb	r1, [r0, r1]
  32c006:	589a      	ldr	r2, [r3, r2]
  32c008:	0089      	lsls	r1, r1, #2
  32c00a:	588a      	ldr	r2, [r1, r2]
  32c00c:	6812      	ldr	r2, [r2, #0]
  32c00e:	2a03      	cmp	r2, #3
  32c010:	d00b      	beq.n	32c02a <_ZNK10SpawnPoint19GetInnerSpawnCenterEv+0x2e>
  32c012:	2a05      	cmp	r2, #5
  32c014:	d009      	beq.n	32c02a <_ZNK10SpawnPoint19GetInnerSpawnCenterEv+0x2e>
  32c016:	2a11      	cmp	r2, #17
  32c018:	d004      	beq.n	32c024 <_ZNK10SpawnPoint19GetInnerSpawnCenterEv+0x28>
  32c01a:	2a10      	cmp	r2, #16
  32c01c:	d002      	beq.n	32c024 <_ZNK10SpawnPoint19GetInnerSpawnCenterEv+0x28>
  32c01e:	4a06      	ldr	r2, [pc, #24]	(32c038 <_ZNK10SpawnPoint19GetInnerSpawnCenterEv+0x3c>)
  32c020:	5898      	ldr	r0, [r3, r2]
  32c022:	4770      	bx	lr
  32c024:	4a05      	ldr	r2, [pc, #20]	(32c03c <_ZNK10SpawnPoint19GetInnerSpawnCenterEv+0x40>)
  32c026:	5898      	ldr	r0, [r3, r2]
  32c028:	e7fb      	b.n	32c022 <_ZNK10SpawnPoint19GetInnerSpawnCenterEv+0x26>
  32c02a:	4a05      	ldr	r2, [pc, #20]	(32c040 <_ZNK10SpawnPoint19GetInnerSpawnCenterEv+0x44>)
  32c02c:	5898      	ldr	r0, [r3, r2]
  32c02e:	e7f8      	b.n	32c022 <_ZNK10SpawnPoint19GetInnerSpawnCenterEv+0x26>
  32c030:	00347b82 	.word	0x00347b82
  32c034:	000009c0 	.word	0x000009c0
  32c038:	00002ae8 	.word	0x00002ae8
  32c03c:	000008c0 	.word	0x000008c0
  32c040:	00002864 	.word	0x00002864
