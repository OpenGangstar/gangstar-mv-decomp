/* _ZN13ScriptManager18setRandomAnimationER20RandomAnimationEntryi
 * ScriptManager::setRandomAnimation(RandomAnimationEntry&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49716
 * Address: 0x00307329  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49716
 * Status: analysis listing
 */

00307328 <_ZN13ScriptManager18setRandomAnimationER20RandomAnimationEntryi>:
  307328:	b570      	push	{r4, r5, r6, lr}
  30732a:	680e      	ldr	r6, [r1, #0]
  30732c:	b084      	sub	sp, #16
  30732e:	1c0c      	adds	r4, r1, #0
  307330:	2502      	movs	r5, #2
  307332:	f777 ef4a 	blx	27f1c8 <_stack+0x1ff1c8>
  307336:	68a1      	ldr	r1, [r4, #8]
  307338:	f777 ecfa 	blx	27ed30 <_stack+0x1fed30>
  30733c:	6863      	ldr	r3, [r4, #4]
  30733e:	18c9      	adds	r1, r1, r3
  307340:	60e1      	str	r1, [r4, #12]
  307342:	3d01      	subs	r5, #1
  307344:	d2f5      	bcs.n	307332 <_ZN13ScriptManager18setRandomAnimationER20RandomAnimationEntryi+0xa>
  307346:	2206      	movs	r2, #6
  307348:	6830      	ldr	r0, [r6, #0]
  30734a:	9200      	str	r2, [sp, #0]
  30734c:	2296      	movs	r2, #150
  30734e:	0052      	lsls	r2, r2, #1
  307350:	9201      	str	r2, [sp, #4]
  307352:	23c4      	movs	r3, #196
  307354:	2200      	movs	r2, #0
  307356:	9202      	str	r2, [sp, #8]
  307358:	005b      	lsls	r3, r3, #1
  30735a:	22fe      	movs	r2, #254
  30735c:	58c4      	ldr	r4, [r0, r3]
  30735e:	0592      	lsls	r2, r2, #22
  307360:	1c30      	adds	r0, r6, #0
  307362:	2300      	movs	r3, #0
  307364:	47a0      	blx	r4
  307366:	b004      	add	sp, #16
  307368:	bd70      	pop	{r4, r5, r6, pc}
