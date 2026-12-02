/* _ZN12AIControllerC2EP11LevelObject
 * AIController::AIController(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51344
 * Address: 0x002c85b9  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: AIController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51344
 * Status: analysis listing
 */

002c85b8 <_ZN12AIControllerC2EP11LevelObject>:
  2c85b8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c85ba:	1c06      	adds	r6, r0, #0
  2c85bc:	2500      	movs	r5, #0
  2c85be:	3608      	adds	r6, #8
  2c85c0:	1c04      	adds	r4, r0, #0
  2c85c2:	6001      	str	r1, [r0, #0]
  2c85c4:	6045      	str	r5, [r0, #4]
  2c85c6:	1c30      	adds	r0, r6, #0
  2c85c8:	f7ff ffc2 	bl	2c8550 <_ZN12AIController8DecisionC1Ev>
  2c85cc:	1c20      	adds	r0, r4, #0
  2c85ce:	1c27      	adds	r7, r4, #0
  2c85d0:	3064      	adds	r0, #100
  2c85d2:	f7ff ffbd 	bl	2c8550 <_ZN12AIController8DecisionC1Ev>
  2c85d6:	37c4      	adds	r7, #196
  2c85d8:	23c0      	movs	r3, #192
  2c85da:	50e5      	str	r5, [r4, r3]
  2c85dc:	1c38      	adds	r0, r7, #0
  2c85de:	f7ff ffb7 	bl	2c8550 <_ZN12AIController8DecisionC1Ev>
  2c85e2:	2390      	movs	r3, #144
  2c85e4:	005b      	lsls	r3, r3, #1
  2c85e6:	18e0      	adds	r0, r4, r3
  2c85e8:	f7ff ffb2 	bl	2c8550 <_ZN12AIController8DecisionC1Ev>
  2c85ec:	23be      	movs	r3, #190
  2c85ee:	005b      	lsls	r3, r3, #1
  2c85f0:	50e5      	str	r5, [r4, r3]
  2c85f2:	23c2      	movs	r3, #194
  2c85f4:	005b      	lsls	r3, r3, #1
  2c85f6:	50e6      	str	r6, [r4, r3]
  2c85f8:	23c0      	movs	r3, #192
  2c85fa:	005b      	lsls	r3, r3, #1
  2c85fc:	50e7      	str	r7, [r4, r3]
  2c85fe:	1c20      	adds	r0, r4, #0
  2c8600:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
