/* _Z14IsForceRespawnv
 * IsForceRespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61357
 * Address: 0x0032bf35  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:IsForceRespawn
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61357
 * Status: analysis listing
 */

0032bf34 <_Z14IsForceRespawnv>:
  32bf34:	4b04      	ldr	r3, [pc, #16]	(32bf48 <_Z14IsForceRespawnv+0x14>)
  32bf36:	4a05      	ldr	r2, [pc, #20]	(32bf4c <_Z14IsForceRespawnv+0x18>)
  32bf38:	447b      	add	r3, pc
  32bf3a:	589b      	ldr	r3, [r3, r2]
  32bf3c:	681b      	ldr	r3, [r3, #0]
  32bf3e:	17d8      	asrs	r0, r3, #31
  32bf40:	1ac3      	subs	r3, r0, r3
  32bf42:	0fd8      	lsrs	r0, r3, #31
  32bf44:	4770      	bx	lr
  32bf46:	46c0      	nop			(mov r8, r8)
  32bf48:	00347c4c 	.word	0x00347c4c
  32bf4c:	000005bc 	.word	0x000005bc
