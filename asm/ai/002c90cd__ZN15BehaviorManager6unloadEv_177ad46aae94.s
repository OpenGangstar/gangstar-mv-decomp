/* _ZN15BehaviorManager6unloadEv
 * BehaviorManager::unload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70393
 * Address: 0x002c90cd  Size: 0x3a
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70393
 * Status: analysis listing
 */

002c90cc <_ZN15BehaviorManager6unloadEv>:
  2c90cc:	b570      	push	{r4, r5, r6, lr}
  2c90ce:	6801      	ldr	r1, [r0, #0]
  2c90d0:	1c05      	adds	r5, r0, #0
  2c90d2:	2900      	cmp	r1, #0
  2c90d4:	dd15      	ble.n	2c9102 <_ZN15BehaviorManager6unloadEv+0x36>
  2c90d6:	6842      	ldr	r2, [r0, #4]
  2c90d8:	2400      	movs	r4, #0
  2c90da:	00a3      	lsls	r3, r4, #2
  2c90dc:	5898      	ldr	r0, [r3, r2]
  2c90de:	2800      	cmp	r0, #0
  2c90e0:	d004      	beq.n	2c90ec <_ZN15BehaviorManager6unloadEv+0x20>
  2c90e2:	6803      	ldr	r3, [r0, #0]
  2c90e4:	699b      	ldr	r3, [r3, #24]
  2c90e6:	4798      	blx	r3
  2c90e8:	686a      	ldr	r2, [r5, #4]
  2c90ea:	6829      	ldr	r1, [r5, #0]
  2c90ec:	3401      	adds	r4, #1
  2c90ee:	42a1      	cmp	r1, r4
  2c90f0:	dcf3      	bgt.n	2c90da <_ZN15BehaviorManager6unloadEv+0xe>
  2c90f2:	2a00      	cmp	r2, #0
  2c90f4:	d002      	beq.n	2c90fc <_ZN15BehaviorManager6unloadEv+0x30>
  2c90f6:	1c10      	adds	r0, r2, #0
  2c90f8:	f7b8 f98e 	bl	281418 <_ZdaPv>
  2c90fc:	2300      	movs	r3, #0
  2c90fe:	606b      	str	r3, [r5, #4]
  2c9100:	bd70      	pop	{r4, r5, r6, pc}
  2c9102:	6842      	ldr	r2, [r0, #4]
  2c9104:	e7f5      	b.n	2c90f2 <_ZN15BehaviorManager6unloadEv+0x26>
