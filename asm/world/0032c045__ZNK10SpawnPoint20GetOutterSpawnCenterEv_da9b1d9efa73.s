/* _ZNK10SpawnPoint20GetOutterSpawnCenterEv
 * SpawnPoint::GetOutterSpawnCenter() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51549
 * Address: 0x0032c045  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51549
 * Status: analysis listing
 */

0032c044 <_ZNK10SpawnPoint20GetOutterSpawnCenterEv>:
  32c044:	4b09      	ldr	r3, [pc, #36]	(32c06c <_ZNK10SpawnPoint20GetOutterSpawnCenterEv+0x28>)
  32c046:	4a0a      	ldr	r2, [pc, #40]	(32c070 <_ZNK10SpawnPoint20GetOutterSpawnCenterEv+0x2c>)
  32c048:	212c      	movs	r1, #44
  32c04a:	447b      	add	r3, pc
  32c04c:	5c41      	ldrb	r1, [r0, r1]
  32c04e:	589a      	ldr	r2, [r3, r2]
  32c050:	0089      	lsls	r1, r1, #2
  32c052:	588a      	ldr	r2, [r1, r2]
  32c054:	6812      	ldr	r2, [r2, #0]
  32c056:	2a05      	cmp	r2, #5
  32c058:	d004      	beq.n	32c064 <_ZNK10SpawnPoint20GetOutterSpawnCenterEv+0x20>
  32c05a:	2a03      	cmp	r2, #3
  32c05c:	d002      	beq.n	32c064 <_ZNK10SpawnPoint20GetOutterSpawnCenterEv+0x20>
  32c05e:	4a05      	ldr	r2, [pc, #20]	(32c074 <_ZNK10SpawnPoint20GetOutterSpawnCenterEv+0x30>)
  32c060:	5898      	ldr	r0, [r3, r2]
  32c062:	4770      	bx	lr
  32c064:	4a04      	ldr	r2, [pc, #16]	(32c078 <_ZNK10SpawnPoint20GetOutterSpawnCenterEv+0x34>)
  32c066:	5898      	ldr	r0, [r3, r2]
  32c068:	e7fb      	b.n	32c062 <_ZNK10SpawnPoint20GetOutterSpawnCenterEv+0x1e>
  32c06a:	46c0      	nop			(mov r8, r8)
  32c06c:	00347b3a 	.word	0x00347b3a
  32c070:	000009c0 	.word	0x000009c0
  32c074:	00002274 	.word	0x00002274
  32c078:	00003008 	.word	0x00003008
