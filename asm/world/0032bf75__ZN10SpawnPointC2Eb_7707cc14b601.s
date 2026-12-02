/* _ZN10SpawnPointC2Eb
 * SpawnPoint::SpawnPoint(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66351
 * Address: 0x0032bf75  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66351
 * Status: analysis listing
 */

0032bf74 <_ZN10SpawnPointC2Eb>:
  32bf74:	4b08      	ldr	r3, [pc, #32]	(32bf98 <_ZN10SpawnPointC2Eb+0x24>)
  32bf76:	4a09      	ldr	r2, [pc, #36]	(32bf9c <_ZN10SpawnPointC2Eb+0x28>)
  32bf78:	447b      	add	r3, pc
  32bf7a:	589a      	ldr	r2, [r3, r2]
  32bf7c:	2300      	movs	r3, #0
  32bf7e:	6043      	str	r3, [r0, #4]
  32bf80:	6083      	str	r3, [r0, #8]
  32bf82:	60c3      	str	r3, [r0, #12]
  32bf84:	6103      	str	r3, [r0, #16]
  32bf86:	6143      	str	r3, [r0, #20]
  32bf88:	6183      	str	r3, [r0, #24]
  32bf8a:	23fe      	movs	r3, #254
  32bf8c:	3208      	adds	r2, #8
  32bf8e:	059b      	lsls	r3, r3, #22
  32bf90:	6002      	str	r2, [r0, #0]
  32bf92:	61c3      	str	r3, [r0, #28]
  32bf94:	4770      	bx	lr
  32bf96:	46c0      	nop			(mov r8, r8)
  32bf98:	00347c0c 	.word	0x00347c0c
  32bf9c:	00002344 	.word	0x00002344
