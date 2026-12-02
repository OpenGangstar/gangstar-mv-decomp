/* _ZN15FactionsManager9isHostileEii
 * FactionsManager::isHostile(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53673
 * Address: 0x00321dd5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: FactionsManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53673
 * Status: analysis listing
 */

00321dd4 <_ZN15FactionsManager9isHostileEii>:
  321dd4:	4b06      	ldr	r3, [pc, #24]	(321df0 <_ZN15FactionsManager9isHostileEii+0x1c>)
  321dd6:	4807      	ldr	r0, [pc, #28]	(321df4 <_ZN15FactionsManager9isHostileEii+0x20>)
  321dd8:	447b      	add	r3, pc
  321dda:	581b      	ldr	r3, [r3, r0]
  321ddc:	0088      	lsls	r0, r1, #2
  321dde:	1840      	adds	r0, r0, r1
  321de0:	0040      	lsls	r0, r0, #1
  321de2:	1841      	adds	r1, r0, r1
  321de4:	1889      	adds	r1, r1, r2
  321de6:	0089      	lsls	r1, r1, #2
  321de8:	58c8      	ldr	r0, [r1, r3]
  321dea:	0fc0      	lsrs	r0, r0, #31
  321dec:	4770      	bx	lr
  321dee:	46c0      	nop			(mov r8, r8)
  321df0:	00351dac 	.word	0x00351dac
  321df4:	00000f38 	.word	0x00000f38
