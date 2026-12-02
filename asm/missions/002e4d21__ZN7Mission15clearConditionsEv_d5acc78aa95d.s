/* _ZN7Mission15clearConditionsEv
 * Mission::clearConditions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70010
 * Address: 0x002e4d21  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70010
 * Status: analysis listing
 */

002e4d20 <_ZN7Mission15clearConditionsEv>:
  2e4d20:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e4d22:	6f83      	ldr	r3, [r0, #120]
  2e4d24:	1c06      	adds	r6, r0, #0
  2e4d26:	2b00      	cmp	r3, #0
  2e4d28:	dd0e      	ble.n	2e4d48 <_ZN7Mission15clearConditionsEv+0x28>
  2e4d2a:	1c05      	adds	r5, r0, #0
  2e4d2c:	3558      	adds	r5, #88
  2e4d2e:	2400      	movs	r4, #0
  2e4d30:	2700      	movs	r7, #0
  2e4d32:	6828      	ldr	r0, [r5, #0]
  2e4d34:	2800      	cmp	r0, #0
  2e4d36:	d003      	beq.n	2e4d40 <_ZN7Mission15clearConditionsEv+0x20>
  2e4d38:	6803      	ldr	r3, [r0, #0]
  2e4d3a:	685b      	ldr	r3, [r3, #4]
  2e4d3c:	4798      	blx	r3
  2e4d3e:	6fb3      	ldr	r3, [r6, #120]
  2e4d40:	3401      	adds	r4, #1
  2e4d42:	c580      	stmia	r5!, {r7}
  2e4d44:	42a3      	cmp	r3, r4
  2e4d46:	dcf4      	bgt.n	2e4d32 <_ZN7Mission15clearConditionsEv+0x12>
  2e4d48:	2300      	movs	r3, #0
  2e4d4a:	67b3      	str	r3, [r6, #120]
  2e4d4c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
