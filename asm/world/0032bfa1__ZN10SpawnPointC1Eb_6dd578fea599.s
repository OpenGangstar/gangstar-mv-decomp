/* _ZN10SpawnPointC1Eb
 * SpawnPoint::SpawnPoint(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55037
 * Address: 0x0032bfa1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55037
 * Status: analysis listing
 */

0032bfa0 <_ZN10SpawnPointC1Eb>:
  32bfa0:	4b08      	ldr	r3, [pc, #32]	(32bfc4 <_ZN10SpawnPointC1Eb+0x24>)
  32bfa2:	4a09      	ldr	r2, [pc, #36]	(32bfc8 <_ZN10SpawnPointC1Eb+0x28>)
  32bfa4:	447b      	add	r3, pc
  32bfa6:	589a      	ldr	r2, [r3, r2]
  32bfa8:	2300      	movs	r3, #0
  32bfaa:	6043      	str	r3, [r0, #4]
  32bfac:	6083      	str	r3, [r0, #8]
  32bfae:	60c3      	str	r3, [r0, #12]
  32bfb0:	6103      	str	r3, [r0, #16]
  32bfb2:	6143      	str	r3, [r0, #20]
  32bfb4:	6183      	str	r3, [r0, #24]
  32bfb6:	23fe      	movs	r3, #254
  32bfb8:	3208      	adds	r2, #8
  32bfba:	059b      	lsls	r3, r3, #22
  32bfbc:	6002      	str	r2, [r0, #0]
  32bfbe:	61c3      	str	r3, [r0, #28]
  32bfc0:	4770      	bx	lr
  32bfc2:	46c0      	nop			(mov r8, r8)
  32bfc4:	00347be0 	.word	0x00347be0
  32bfc8:	00002344 	.word	0x00002344
