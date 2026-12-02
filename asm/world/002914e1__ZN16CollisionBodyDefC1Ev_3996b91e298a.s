/* _ZN16CollisionBodyDefC1Ev
 * CollisionBodyDef::CollisionBodyDef()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55127
 * Address: 0x002914e1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionBodyDef; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55127
 * Status: analysis listing
 */

002914e0 <_ZN16CollisionBodyDefC1Ev>:
  2914e0:	b510      	push	{r4, lr}
  2914e2:	1c04      	adds	r4, r0, #0
  2914e4:	f7ff ffee 	bl	2914c4 <_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EEC1Ej.clone.11>
  2914e8:	2300      	movs	r3, #0
  2914ea:	6123      	str	r3, [r4, #16]
  2914ec:	6163      	str	r3, [r4, #20]
  2914ee:	60e3      	str	r3, [r4, #12]
  2914f0:	61a3      	str	r3, [r4, #24]
  2914f2:	6223      	str	r3, [r4, #32]
  2914f4:	6263      	str	r3, [r4, #36]
  2914f6:	62a3      	str	r3, [r4, #40]
  2914f8:	62e3      	str	r3, [r4, #44]
  2914fa:	6323      	str	r3, [r4, #48]
  2914fc:	2101      	movs	r1, #1
  2914fe:	2334      	movs	r3, #52
  291500:	2200      	movs	r2, #0
  291502:	54e1      	strb	r1, [r4, r3]
  291504:	2335      	movs	r3, #53
  291506:	54e2      	strb	r2, [r4, r3]
  291508:	2336      	movs	r3, #54
  29150a:	54e2      	strb	r2, [r4, r3]
  29150c:	2337      	movs	r3, #55
  29150e:	1c20      	adds	r0, r4, #0
  291510:	61e2      	str	r2, [r4, #28]
  291512:	54e2      	strb	r2, [r4, r3]
  291514:	63a2      	str	r2, [r4, #56]
  291516:	bd10      	pop	{r4, pc}
