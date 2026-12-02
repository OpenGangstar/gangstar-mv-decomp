/* _ZN12AIControllerC1EP11LevelObject
 * AIController::AIController(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63710
 * Address: 0x002c856d  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: AIController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63710
 * Status: analysis listing
 */

002c856c <_ZN12AIControllerC1EP11LevelObject>:
  2c856c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c856e:	1c06      	adds	r6, r0, #0
  2c8570:	2500      	movs	r5, #0
  2c8572:	3608      	adds	r6, #8
  2c8574:	1c04      	adds	r4, r0, #0
  2c8576:	6001      	str	r1, [r0, #0]
  2c8578:	6045      	str	r5, [r0, #4]
  2c857a:	1c30      	adds	r0, r6, #0
  2c857c:	f7ff ffe8 	bl	2c8550 <_ZN12AIController8DecisionC1Ev>
  2c8580:	1c20      	adds	r0, r4, #0
  2c8582:	1c27      	adds	r7, r4, #0
  2c8584:	3064      	adds	r0, #100
  2c8586:	f7ff ffe3 	bl	2c8550 <_ZN12AIController8DecisionC1Ev>
  2c858a:	37c4      	adds	r7, #196
  2c858c:	23c0      	movs	r3, #192
  2c858e:	50e5      	str	r5, [r4, r3]
  2c8590:	1c38      	adds	r0, r7, #0
  2c8592:	f7ff ffdd 	bl	2c8550 <_ZN12AIController8DecisionC1Ev>
  2c8596:	2390      	movs	r3, #144
  2c8598:	005b      	lsls	r3, r3, #1
  2c859a:	18e0      	adds	r0, r4, r3
  2c859c:	f7ff ffd8 	bl	2c8550 <_ZN12AIController8DecisionC1Ev>
  2c85a0:	23be      	movs	r3, #190
  2c85a2:	005b      	lsls	r3, r3, #1
  2c85a4:	50e5      	str	r5, [r4, r3]
  2c85a6:	23c2      	movs	r3, #194
  2c85a8:	005b      	lsls	r3, r3, #1
  2c85aa:	50e6      	str	r6, [r4, r3]
  2c85ac:	23c0      	movs	r3, #192
  2c85ae:	005b      	lsls	r3, r3, #1
  2c85b0:	50e7      	str	r7, [r4, r3]
  2c85b2:	1c20      	adds	r0, r4, #0
  2c85b4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
