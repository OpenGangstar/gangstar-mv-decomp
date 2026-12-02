/* _ZN12StateMachine6wakeupEv
 * StateMachine::wakeup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58984
 * Address: 0x0028e239  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58984
 * Status: analysis listing
 */

0028e238 <_ZN12StateMachine6wakeupEv>:
  28e238:	b570      	push	{r4, r5, r6, lr}
  28e23a:	68c4      	ldr	r4, [r0, #12]
  28e23c:	6903      	ldr	r3, [r0, #16]
  28e23e:	1c05      	adds	r5, r0, #0
  28e240:	429c      	cmp	r4, r3
  28e242:	d007      	beq.n	28e254 <_ZN12StateMachine6wakeupEv+0x1c>
  28e244:	cc01      	ldmia	r4!, {r0}
  28e246:	1c29      	adds	r1, r5, #0
  28e248:	6803      	ldr	r3, [r0, #0]
  28e24a:	6a9b      	ldr	r3, [r3, #40]
  28e24c:	4798      	blx	r3
  28e24e:	692b      	ldr	r3, [r5, #16]
  28e250:	429c      	cmp	r4, r3
  28e252:	d1f7      	bne.n	28e244 <_ZN12StateMachine6wakeupEv+0xc>
  28e254:	bd70      	pop	{r4, r5, r6, pc}
