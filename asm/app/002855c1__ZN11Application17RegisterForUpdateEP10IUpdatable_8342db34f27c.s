/* _ZN11Application17RegisterForUpdateEP10IUpdatable
 * Application::RegisterForUpdate(IUpdatable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54933
 * Address: 0x002855c1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54933
 * Status: analysis listing
 */

002855c0 <_ZN11Application17RegisterForUpdateEP10IUpdatable>:
  2855c0:	b570      	push	{r4, r5, r6, lr}
  2855c2:	1c05      	adds	r5, r0, #0
  2855c4:	1e0e      	subs	r6, r1, #0
  2855c6:	d011      	beq.n	2855ec <_ZN11Application17RegisterForUpdateEP10IUpdatable+0x2c>
  2855c8:	4b09      	ldr	r3, [pc, #36]	(2855f0 <_ZN11Application17RegisterForUpdateEP10IUpdatable+0x30>)
  2855ca:	58c4      	ldr	r4, [r0, r3]
  2855cc:	18c3      	adds	r3, r0, r3
  2855ce:	429c      	cmp	r4, r3
  2855d0:	d002      	beq.n	2855d8 <_ZN11Application17RegisterForUpdateEP10IUpdatable+0x18>
  2855d2:	6824      	ldr	r4, [r4, #0]
  2855d4:	42a3      	cmp	r3, r4
  2855d6:	d1fc      	bne.n	2855d2 <_ZN11Application17RegisterForUpdateEP10IUpdatable+0x12>
  2855d8:	200c      	movs	r0, #12
  2855da:	f7fc f865 	bl	2816a8 <_Z11CustomAllocj>
  2855de:	4b05      	ldr	r3, [pc, #20]	(2855f4 <_ZN11Application17RegisterForUpdateEP10IUpdatable+0x34>)
  2855e0:	6086      	str	r6, [r0, #8]
  2855e2:	6004      	str	r4, [r0, #0]
  2855e4:	58ea      	ldr	r2, [r5, r3]
  2855e6:	6042      	str	r2, [r0, #4]
  2855e8:	6010      	str	r0, [r2, #0]
  2855ea:	50e8      	str	r0, [r5, r3]
  2855ec:	bd70      	pop	{r4, r5, r6, pc}
  2855ee:	46c0      	nop			(mov r8, r8)
  2855f0:	0001799c 	.word	0x0001799c
  2855f4:	000179a0 	.word	0x000179a0
