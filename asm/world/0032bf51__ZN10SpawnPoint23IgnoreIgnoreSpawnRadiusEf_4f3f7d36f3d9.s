/* _ZN10SpawnPoint23IgnoreIgnoreSpawnRadiusEf
 * SpawnPoint::IgnoreIgnoreSpawnRadius(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60608
 * Address: 0x0032bf51  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60608
 * Status: analysis listing
 */

0032bf50 <_ZN10SpawnPoint23IgnoreIgnoreSpawnRadiusEf>:
  32bf50:	b510      	push	{r4, lr}
  32bf52:	4b05      	ldr	r3, [pc, #20]	(32bf68 <_ZN10SpawnPoint23IgnoreIgnoreSpawnRadiusEf+0x18>)
  32bf54:	4a05      	ldr	r2, [pc, #20]	(32bf6c <_ZN10SpawnPoint23IgnoreIgnoreSpawnRadiusEf+0x1c>)
  32bf56:	4906      	ldr	r1, [pc, #24]	(32bf70 <_ZN10SpawnPoint23IgnoreIgnoreSpawnRadiusEf+0x20>)
  32bf58:	447b      	add	r3, pc
  32bf5a:	589c      	ldr	r4, [r3, r2]
  32bf5c:	f753 e916 	blx	27f18c <_stack+0x1ff18c>
  32bf60:	f752 ed18 	blx	27e994 <_stack+0x1fe994>
  32bf64:	6020      	str	r0, [r4, #0]
  32bf66:	bd10      	pop	{r4, pc}
  32bf68:	00347c2c 	.word	0x00347c2c
  32bf6c:	000005bc 	.word	0x000005bc
  32bf70:	447a0000 	.word	0x447a0000
