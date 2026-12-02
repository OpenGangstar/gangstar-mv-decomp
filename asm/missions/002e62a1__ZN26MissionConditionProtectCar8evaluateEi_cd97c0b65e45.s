/* _ZN26MissionConditionProtectCar8evaluateEi
 * MissionConditionProtectCar::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47353
 * Address: 0x002e62a1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectCar
 * Source file candidate: MissionConditionProtectCar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47353
 * Status: analysis listing
 */

002e62a0 <_ZN26MissionConditionProtectCar8evaluateEi>:
  2e62a0:	b510      	push	{r4, lr}
  2e62a2:	1c04      	adds	r4, r0, #0
  2e62a4:	6840      	ldr	r0, [r0, #4]
  2e62a6:	2388      	movs	r3, #136
  2e62a8:	6802      	ldr	r2, [r0, #0]
  2e62aa:	58d3      	ldr	r3, [r2, r3]
  2e62ac:	4798      	blx	r3
  2e62ae:	1c03      	adds	r3, r0, #0
  2e62b0:	2001      	movs	r0, #1
  2e62b2:	2b00      	cmp	r3, #0
  2e62b4:	d006      	beq.n	2e62c4 <_ZN26MissionConditionProtectCar8evaluateEi+0x24>
  2e62b6:	4b04      	ldr	r3, [pc, #16]	(2e62c8 <_ZN26MissionConditionProtectCar8evaluateEi+0x28>)
  2e62b8:	6862      	ldr	r2, [r4, #4]
  2e62ba:	5cd0      	ldrb	r0, [r2, r3]
  2e62bc:	2301      	movs	r3, #1
  2e62be:	4058      	eors	r0, r3
  2e62c0:	0600      	lsls	r0, r0, #24
  2e62c2:	0e00      	lsrs	r0, r0, #24
  2e62c4:	bd10      	pop	{r4, pc}
  2e62c6:	46c0      	nop			(mov r8, r8)
  2e62c8:	000001c9 	.word	0x000001c9
