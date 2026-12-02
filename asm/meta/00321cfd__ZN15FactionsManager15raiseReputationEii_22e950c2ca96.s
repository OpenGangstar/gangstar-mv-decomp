/* _ZN15FactionsManager15raiseReputationEii
 * FactionsManager::raiseReputation(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66682
 * Address: 0x00321cfd  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: FactionsManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66682
 * Status: analysis listing
 */

00321cfc <_ZN15FactionsManager15raiseReputationEii>:
  321cfc:	b570      	push	{r4, r5, r6, lr}
  321cfe:	4b0e      	ldr	r3, [pc, #56]	(321d38 <_ZN15FactionsManager15raiseReputationEii+0x3c>)
  321d00:	447b      	add	r3, pc
  321d02:	4291      	cmp	r1, r2
  321d04:	d014      	beq.n	321d30 <_ZN15FactionsManager15raiseReputationEii+0x34>
  321d06:	4e0d      	ldr	r6, [pc, #52]	(321d3c <_ZN15FactionsManager15raiseReputationEii+0x40>)
  321d08:	008d      	lsls	r5, r1, #2
  321d0a:	186d      	adds	r5, r5, r1
  321d0c:	006d      	lsls	r5, r5, #1
  321d0e:	599c      	ldr	r4, [r3, r6]
  321d10:	186d      	adds	r5, r5, r1
  321d12:	18ad      	adds	r5, r5, r2
  321d14:	00ad      	lsls	r5, r5, #2
  321d16:	5928      	ldr	r0, [r5, r4]
  321d18:	3064      	adds	r0, #100
  321d1a:	5128      	str	r0, [r5, r4]
  321d1c:	2864      	cmp	r0, #100
  321d1e:	dc08      	bgt.n	321d32 <_ZN15FactionsManager15raiseReputationEii+0x36>
  321d20:	0094      	lsls	r4, r2, #2
  321d22:	18a4      	adds	r4, r4, r2
  321d24:	0064      	lsls	r4, r4, #1
  321d26:	599b      	ldr	r3, [r3, r6]
  321d28:	18a2      	adds	r2, r4, r2
  321d2a:	1851      	adds	r1, r2, r1
  321d2c:	0089      	lsls	r1, r1, #2
  321d2e:	50c8      	str	r0, [r1, r3]
  321d30:	bd70      	pop	{r4, r5, r6, pc}
  321d32:	2064      	movs	r0, #100
  321d34:	5128      	str	r0, [r5, r4]
  321d36:	e7f3      	b.n	321d20 <_ZN15FactionsManager15raiseReputationEii+0x24>
  321d38:	00351e84 	.word	0x00351e84
  321d3c:	00000f38 	.word	0x00000f38
