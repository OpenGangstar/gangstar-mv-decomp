/* _ZNK7Mission7missionEi
 * Mission::mission(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61870
 * Address: 0x002e4c8d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61870
 * Status: analysis listing
 */

002e4c8c <_ZNK7Mission7missionEi>:
  2e4c8c:	2900      	cmp	r1, #0
  2e4c8e:	da01      	bge.n	2e4c94 <_ZNK7Mission7missionEi+0x8>
  2e4c90:	2000      	movs	r0, #0
  2e4c92:	4770      	bx	lr
  2e4c94:	6d43      	ldr	r3, [r0, #84]
  2e4c96:	4299      	cmp	r1, r3
  2e4c98:	dafa      	bge.n	2e4c90 <_ZNK7Mission7missionEi+0x4>
  2e4c9a:	6d03      	ldr	r3, [r0, #80]
  2e4c9c:	0089      	lsls	r1, r1, #2
  2e4c9e:	58c8      	ldr	r0, [r1, r3]
  2e4ca0:	e7f7      	b.n	2e4c92 <_ZNK7Mission7missionEi+0x6>
