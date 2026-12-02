/* _ZNK12StateMachine4drawEv
 * StateMachine::draw() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48923
 * Address: 0x0028e171  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48923
 * Status: analysis listing
 */

0028e170 <_ZNK12StateMachine4drawEv>:
  28e170:	b570      	push	{r4, r5, r6, lr}
  28e172:	6903      	ldr	r3, [r0, #16]
  28e174:	68c2      	ldr	r2, [r0, #12]
  28e176:	1c04      	adds	r4, r0, #0
  28e178:	1a9a      	subs	r2, r3, r2
  28e17a:	1092      	asrs	r2, r2, #2
  28e17c:	2a00      	cmp	r2, #0
  28e17e:	d00a      	beq.n	28e196 <_ZNK12StateMachine4drawEv+0x26>
  28e180:	2524      	movs	r5, #36
  28e182:	2201      	movs	r2, #1
  28e184:	5542      	strb	r2, [r0, r5]
  28e186:	3b04      	subs	r3, #4
  28e188:	6818      	ldr	r0, [r3, #0]
  28e18a:	1c21      	adds	r1, r4, #0
  28e18c:	6803      	ldr	r3, [r0, #0]
  28e18e:	69db      	ldr	r3, [r3, #28]
  28e190:	4798      	blx	r3
  28e192:	2300      	movs	r3, #0
  28e194:	5563      	strb	r3, [r4, r5]
  28e196:	bd70      	pop	{r4, r5, r6, pc}
