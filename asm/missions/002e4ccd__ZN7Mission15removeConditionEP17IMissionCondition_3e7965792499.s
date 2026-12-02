/* _ZN7Mission15removeConditionEP17IMissionCondition
 * Mission::removeCondition(IMissionCondition*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69634
 * Address: 0x002e4ccd  Size: 0x52
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69634
 * Status: analysis listing
 */

002e4ccc <_ZN7Mission15removeConditionEP17IMissionCondition>:
  2e4ccc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e4cce:	6f82      	ldr	r2, [r0, #120]
  2e4cd0:	1c07      	adds	r7, r0, #0
  2e4cd2:	1c0e      	adds	r6, r1, #0
  2e4cd4:	2a00      	cmp	r2, #0
  2e4cd6:	dd21      	ble.n	2e4d1c <_ZN7Mission15removeConditionEP17IMissionCondition+0x50>
  2e4cd8:	1c04      	adds	r4, r0, #0
  2e4cda:	3454      	adds	r4, #84
  2e4cdc:	2500      	movs	r5, #0
  2e4cde:	2100      	movs	r1, #0
  2e4ce0:	e006      	b.n	2e4cf0 <_ZN7Mission15removeConditionEP17IMissionCondition+0x24>
  2e4ce2:	2900      	cmp	r1, #0
  2e4ce4:	d000      	beq.n	2e4ce8 <_ZN7Mission15removeConditionEP17IMissionCondition+0x1c>
  2e4ce6:	6023      	str	r3, [r4, #0]
  2e4ce8:	3501      	adds	r5, #1
  2e4cea:	3404      	adds	r4, #4
  2e4cec:	42aa      	cmp	r2, r5
  2e4cee:	dd0f      	ble.n	2e4d10 <_ZN7Mission15removeConditionEP17IMissionCondition+0x44>
  2e4cf0:	6863      	ldr	r3, [r4, #4]
  2e4cf2:	42b3      	cmp	r3, r6
  2e4cf4:	d1f5      	bne.n	2e4ce2 <_ZN7Mission15removeConditionEP17IMissionCondition+0x16>
  2e4cf6:	2101      	movs	r1, #1
  2e4cf8:	2e00      	cmp	r6, #0
  2e4cfa:	d0f5      	beq.n	2e4ce8 <_ZN7Mission15removeConditionEP17IMissionCondition+0x1c>
  2e4cfc:	6833      	ldr	r3, [r6, #0]
  2e4cfe:	1c30      	adds	r0, r6, #0
  2e4d00:	3501      	adds	r5, #1
  2e4d02:	685b      	ldr	r3, [r3, #4]
  2e4d04:	4798      	blx	r3
  2e4d06:	6fba      	ldr	r2, [r7, #120]
  2e4d08:	2101      	movs	r1, #1
  2e4d0a:	3404      	adds	r4, #4
  2e4d0c:	42aa      	cmp	r2, r5
  2e4d0e:	dcef      	bgt.n	2e4cf0 <_ZN7Mission15removeConditionEP17IMissionCondition+0x24>
  2e4d10:	1e53      	subs	r3, r2, #1
  2e4d12:	3215      	adds	r2, #21
  2e4d14:	67bb      	str	r3, [r7, #120]
  2e4d16:	0092      	lsls	r2, r2, #2
  2e4d18:	2300      	movs	r3, #0
  2e4d1a:	51d3      	str	r3, [r2, r7]
  2e4d1c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
