/* _ZN15FactionsManager10isFriendlyEii
 * FactionsManager::isFriendly(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64311
 * Address: 0x00321d89  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: FactionsManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64311
 * Status: analysis listing
 */

00321d88 <_ZN15FactionsManager10isFriendlyEii>:
  321d88:	4b07      	ldr	r3, [pc, #28]	(321da8 <_ZN15FactionsManager10isFriendlyEii+0x20>)
  321d8a:	4808      	ldr	r0, [pc, #32]	(321dac <_ZN15FactionsManager10isFriendlyEii+0x24>)
  321d8c:	447b      	add	r3, pc
  321d8e:	581b      	ldr	r3, [r3, r0]
  321d90:	0088      	lsls	r0, r1, #2
  321d92:	1840      	adds	r0, r0, r1
  321d94:	0040      	lsls	r0, r0, #1
  321d96:	1841      	adds	r1, r0, r1
  321d98:	1889      	adds	r1, r1, r2
  321d9a:	0089      	lsls	r1, r1, #2
  321d9c:	58cb      	ldr	r3, [r1, r3]
  321d9e:	17d8      	asrs	r0, r3, #31
  321da0:	1ac3      	subs	r3, r0, r3
  321da2:	0fd8      	lsrs	r0, r3, #31
  321da4:	4770      	bx	lr
  321da6:	46c0      	nop			(mov r8, r8)
  321da8:	00351df8 	.word	0x00351df8
  321dac:	00000f38 	.word	0x00000f38
