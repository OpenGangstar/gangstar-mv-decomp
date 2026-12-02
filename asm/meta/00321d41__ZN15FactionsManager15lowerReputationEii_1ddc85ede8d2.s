/* _ZN15FactionsManager15lowerReputationEii
 * FactionsManager::lowerReputation(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52558
 * Address: 0x00321d41  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: FactionsManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52558
 * Status: analysis listing
 */

00321d40 <_ZN15FactionsManager15lowerReputationEii>:
  321d40:	b5f0      	push	{r4, r5, r6, r7, lr}
  321d42:	4b0f      	ldr	r3, [pc, #60]	(321d80 <_ZN15FactionsManager15lowerReputationEii+0x40>)
  321d44:	447b      	add	r3, pc
  321d46:	4291      	cmp	r1, r2
  321d48:	d015      	beq.n	321d76 <_ZN15FactionsManager15lowerReputationEii+0x36>
  321d4a:	4e0e      	ldr	r6, [pc, #56]	(321d84 <_ZN15FactionsManager15lowerReputationEii+0x44>)
  321d4c:	008d      	lsls	r5, r1, #2
  321d4e:	186d      	adds	r5, r5, r1
  321d50:	006d      	lsls	r5, r5, #1
  321d52:	599c      	ldr	r4, [r3, r6]
  321d54:	186d      	adds	r5, r5, r1
  321d56:	18ad      	adds	r5, r5, r2
  321d58:	00ad      	lsls	r5, r5, #2
  321d5a:	5928      	ldr	r0, [r5, r4]
  321d5c:	3864      	subs	r0, #100
  321d5e:	1c07      	adds	r7, r0, #0
  321d60:	5128      	str	r0, [r5, r4]
  321d62:	3764      	adds	r7, #100
  321d64:	db08      	blt.n	321d78 <_ZN15FactionsManager15lowerReputationEii+0x38>
  321d66:	0094      	lsls	r4, r2, #2
  321d68:	18a4      	adds	r4, r4, r2
  321d6a:	0064      	lsls	r4, r4, #1
  321d6c:	599b      	ldr	r3, [r3, r6]
  321d6e:	18a2      	adds	r2, r4, r2
  321d70:	1851      	adds	r1, r2, r1
  321d72:	0089      	lsls	r1, r1, #2
  321d74:	50c8      	str	r0, [r1, r3]
  321d76:	bdf0      	pop	{r4, r5, r6, r7, pc}
  321d78:	2064      	movs	r0, #100
  321d7a:	4240      	negs	r0, r0
  321d7c:	5128      	str	r0, [r5, r4]
  321d7e:	e7f2      	b.n	321d66 <_ZN15FactionsManager15lowerReputationEii+0x26>
  321d80:	00351e40 	.word	0x00351e40
  321d84:	00000f38 	.word	0x00000f38
