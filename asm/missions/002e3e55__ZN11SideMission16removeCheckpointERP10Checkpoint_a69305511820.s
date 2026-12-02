/* _ZN11SideMission16removeCheckpointERP10Checkpoint
 * SideMission::removeCheckpoint(Checkpoint*&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51977
 * Address: 0x002e3e55  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51977
 * Status: analysis listing
 */

002e3e54 <_ZN11SideMission16removeCheckpointERP10Checkpoint>:
  2e3e54:	b570      	push	{r4, r5, r6, lr}
  2e3e56:	4c0c      	ldr	r4, [pc, #48]	(2e3e88 <_ZN11SideMission16removeCheckpointERP10Checkpoint+0x34>)
  2e3e58:	1c05      	adds	r5, r0, #0
  2e3e5a:	6800      	ldr	r0, [r0, #0]
  2e3e5c:	447c      	add	r4, pc
  2e3e5e:	2800      	cmp	r0, #0
  2e3e60:	d00f      	beq.n	2e3e82 <_ZN11SideMission16removeCheckpointERP10Checkpoint+0x2e>
  2e3e62:	2100      	movs	r1, #0
  2e3e64:	2201      	movs	r2, #1
  2e3e66:	f7d2 fd69 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e3e6a:	6828      	ldr	r0, [r5, #0]
  2e3e6c:	23ac      	movs	r3, #172
  2e3e6e:	6802      	ldr	r2, [r0, #0]
  2e3e70:	58d3      	ldr	r3, [r2, r3]
  2e3e72:	4798      	blx	r3
  2e3e74:	4b05      	ldr	r3, [pc, #20]	(2e3e8c <_ZN11SideMission16removeCheckpointERP10Checkpoint+0x38>)
  2e3e76:	6829      	ldr	r1, [r5, #0]
  2e3e78:	58e3      	ldr	r3, [r4, r3]
  2e3e7a:	6818      	ldr	r0, [r3, #0]
  2e3e7c:	6803      	ldr	r3, [r0, #0]
  2e3e7e:	68db      	ldr	r3, [r3, #12]
  2e3e80:	4798      	blx	r3
  2e3e82:	2300      	movs	r3, #0
  2e3e84:	602b      	str	r3, [r5, #0]
  2e3e86:	bd70      	pop	{r4, r5, r6, pc}
  2e3e88:	0038fd28 	.word	0x0038fd28
  2e3e8c:	000021ac 	.word	0x000021ac
