/* _ZN11Application19UnRegisterForUpdateEP10IUpdatable
 * Application::UnRegisterForUpdate(IUpdatable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53884
 * Address: 0x0028555d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53884
 * Status: analysis listing
 */

0028555c <_ZN11Application19UnRegisterForUpdateEP10IUpdatable>:
  28555c:	b570      	push	{r4, r5, r6, lr}
  28555e:	1e0d      	subs	r5, r1, #0
  285560:	d00c      	beq.n	28557c <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0x20>
  285562:	4b0b      	ldr	r3, [pc, #44]	(285590 <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0x34>)
  285564:	4a0a      	ldr	r2, [pc, #40]	(285590 <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0x34>)
  285566:	58c3      	ldr	r3, [r0, r3]
  285568:	1886      	adds	r6, r0, r2
  28556a:	429e      	cmp	r6, r3
  28556c:	d006      	beq.n	28557c <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0x20>
  28556e:	689a      	ldr	r2, [r3, #8]
  285570:	681c      	ldr	r4, [r3, #0]
  285572:	4295      	cmp	r5, r2
  285574:	d003      	beq.n	28557e <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0x22>
  285576:	1c23      	adds	r3, r4, #0
  285578:	429e      	cmp	r6, r3
  28557a:	d1f8      	bne.n	28556e <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0x12>
  28557c:	bd70      	pop	{r4, r5, r6, pc}
  28557e:	685a      	ldr	r2, [r3, #4]
  285580:	1c18      	adds	r0, r3, #0
  285582:	2100      	movs	r1, #0
  285584:	6014      	str	r4, [r2, #0]
  285586:	6062      	str	r2, [r4, #4]
  285588:	f7fb ff16 	bl	2813b8 <_Z10CustomFreePvi>
  28558c:	1c23      	adds	r3, r4, #0
  28558e:	e7f3      	b.n	285578 <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0x1c>
  285590:	0001799c 	.word	0x0001799c
