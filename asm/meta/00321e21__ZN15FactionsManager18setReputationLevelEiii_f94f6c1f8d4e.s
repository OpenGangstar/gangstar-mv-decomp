/* _ZN15FactionsManager18setReputationLevelEiii
 * FactionsManager::setReputationLevel(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64151
 * Address: 0x00321e21  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: FactionsManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64151
 * Status: analysis listing
 */

00321e20 <_ZN15FactionsManager18setReputationLevelEiii>:
  321e20:	b510      	push	{r4, lr}
  321e22:	4807      	ldr	r0, [pc, #28]	(321e40 <_ZN15FactionsManager18setReputationLevelEiii+0x20>)
  321e24:	4c07      	ldr	r4, [pc, #28]	(321e44 <_ZN15FactionsManager18setReputationLevelEiii+0x24>)
  321e26:	4478      	add	r0, pc
  321e28:	5900      	ldr	r0, [r0, r4]
  321e2a:	008c      	lsls	r4, r1, #2
  321e2c:	1864      	adds	r4, r4, r1
  321e2e:	0064      	lsls	r4, r4, #1
  321e30:	1861      	adds	r1, r4, r1
  321e32:	188a      	adds	r2, r1, r2
  321e34:	2164      	movs	r1, #100
  321e36:	434b      	muls	r3, r1
  321e38:	0092      	lsls	r2, r2, #2
  321e3a:	5013      	str	r3, [r2, r0]
  321e3c:	bd10      	pop	{r4, pc}
  321e3e:	46c0      	nop			(mov r8, r8)
  321e40:	00351d5e 	.word	0x00351d5e
  321e44:	00000f38 	.word	0x00000f38
