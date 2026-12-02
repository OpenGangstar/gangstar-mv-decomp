/* _ZN15BehaviorManager14resolveScriptsEv
 * BehaviorManager::resolveScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59325
 * Address: 0x002c99d1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59325
 * Status: analysis listing
 */

002c99d0 <_ZN15BehaviorManager14resolveScriptsEv>:
  2c99d0:	b570      	push	{r4, r5, r6, lr}
  2c99d2:	6803      	ldr	r3, [r0, #0]
  2c99d4:	1c05      	adds	r5, r0, #0
  2c99d6:	2b00      	cmp	r3, #0
  2c99d8:	dd09      	ble.n	2c99ee <_ZN15BehaviorManager14resolveScriptsEv+0x1e>
  2c99da:	2400      	movs	r4, #0
  2c99dc:	686b      	ldr	r3, [r5, #4]
  2c99de:	00a2      	lsls	r2, r4, #2
  2c99e0:	3401      	adds	r4, #1
  2c99e2:	58d0      	ldr	r0, [r2, r3]
  2c99e4:	f7fe ffac 	bl	2c8940 <_ZN8Behavior14resolveScriptsEv>
  2c99e8:	682b      	ldr	r3, [r5, #0]
  2c99ea:	42a3      	cmp	r3, r4
  2c99ec:	dcf6      	bgt.n	2c99dc <_ZN15BehaviorManager14resolveScriptsEv+0xc>
  2c99ee:	bd70      	pop	{r4, r5, r6, pc}
