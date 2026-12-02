/* _ZN15FactionsManager18getReputationLevelEii
 * FactionsManager::getReputationLevel(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69516
 * Address: 0x00321df9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: FactionsManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69516
 * Status: analysis listing
 */

00321df8 <_ZN15FactionsManager18getReputationLevelEii>:
  321df8:	b510      	push	{r4, lr}
  321dfa:	4b07      	ldr	r3, [pc, #28]	(321e18 <_ZN15FactionsManager18getReputationLevelEii+0x20>)
  321dfc:	4807      	ldr	r0, [pc, #28]	(321e1c <_ZN15FactionsManager18getReputationLevelEii+0x24>)
  321dfe:	447b      	add	r3, pc
  321e00:	581b      	ldr	r3, [r3, r0]
  321e02:	0088      	lsls	r0, r1, #2
  321e04:	1840      	adds	r0, r0, r1
  321e06:	0040      	lsls	r0, r0, #1
  321e08:	1841      	adds	r1, r0, r1
  321e0a:	1889      	adds	r1, r1, r2
  321e0c:	0089      	lsls	r1, r1, #2
  321e0e:	58c8      	ldr	r0, [r1, r3]
  321e10:	2164      	movs	r1, #100
  321e12:	f75c ecf4 	blx	27e7fc <_stack+0x1fe7fc>
  321e16:	bd10      	pop	{r4, pc}
  321e18:	00351d86 	.word	0x00351d86
  321e1c:	00000f38 	.word	0x00000f38
