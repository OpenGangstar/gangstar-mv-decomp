/* _ZNK13ScriptManager17getVehicleToStealEv
 * ScriptManager::getVehicleToSteal() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54369
 * Address: 0x00307559  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54369
 * Status: analysis listing
 */

00307558 <_ZNK13ScriptManager17getVehicleToStealEv>:
  307558:	b5f0      	push	{r4, r5, r6, r7, lr}
  30755a:	4647      	mov	r7, r8
  30755c:	b480      	push	{r7}
  30755e:	23be      	movs	r3, #190
  307560:	009b      	lsls	r3, r3, #2
  307562:	58c2      	ldr	r2, [r0, r3]
  307564:	1c06      	adds	r6, r0, #0
  307566:	2a00      	cmp	r2, #0
  307568:	dd20      	ble.n	3075ac <_ZNK13ScriptManager17getVehicleToStealEv+0x54>
  30756a:	27ba      	movs	r7, #186
  30756c:	2400      	movs	r4, #0
  30756e:	00bf      	lsls	r7, r7, #2
  307570:	4698      	mov	r8, r3
  307572:	e004      	b.n	30757e <_ZNK13ScriptManager17getVehicleToStealEv+0x26>
  307574:	4642      	mov	r2, r8
  307576:	58b3      	ldr	r3, [r6, r2]
  307578:	3401      	adds	r4, #1
  30757a:	42a3      	cmp	r3, r4
  30757c:	dd16      	ble.n	3075ac <_ZNK13ScriptManager17getVehicleToStealEv+0x54>
  30757e:	59f3      	ldr	r3, [r6, r7]
  307580:	00a2      	lsls	r2, r4, #2
  307582:	58d5      	ldr	r5, [r2, r3]
  307584:	1c28      	adds	r0, r5, #0
  307586:	f7e0 faeb 	bl	2e7b60 <_ZNK6Script8getStateEv>
  30758a:	2802      	cmp	r0, #2
  30758c:	d1f2      	bne.n	307574 <_ZNK13ScriptManager17getVehicleToStealEv+0x1c>
  30758e:	1c28      	adds	r0, r5, #0
  307590:	2100      	movs	r1, #0
  307592:	f7e0 fafd 	bl	2e7b90 <_ZNK6Script11peekCommandEi>
  307596:	2800      	cmp	r0, #0
  307598:	d0ec      	beq.n	307574 <_ZNK13ScriptManager17getVehicleToStealEv+0x1c>
  30759a:	6803      	ldr	r3, [r0, #0]
  30759c:	69db      	ldr	r3, [r3, #28]
  30759e:	4798      	blx	r3
  3075a0:	2892      	cmp	r0, #146
  3075a2:	d1e7      	bne.n	307574 <_ZNK13ScriptManager17getVehicleToStealEv+0x1c>
  3075a4:	6968      	ldr	r0, [r5, #20]
  3075a6:	bc04      	pop	{r2}
  3075a8:	4690      	mov	r8, r2
  3075aa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3075ac:	2000      	movs	r0, #0
  3075ae:	e7fa      	b.n	3075a6 <_ZNK13ScriptManager17getVehicleToStealEv+0x4e>
