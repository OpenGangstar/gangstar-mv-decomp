/* _ZN7Vehicle13isCurrentAnimEPKc
 * Vehicle::isCurrentAnim(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49462
 * Address: 0x003476b9  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49462
 * Status: analysis listing
 */

003476b8 <_ZN7Vehicle13isCurrentAnimEPKc>:
  3476b8:	b570      	push	{r4, r5, r6, lr}
  3476ba:	1c04      	adds	r4, r0, #0
  3476bc:	6900      	ldr	r0, [r0, #16]
  3476be:	1c0d      	adds	r5, r1, #0
  3476c0:	f0a1 ff18 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  3476c4:	6803      	ldr	r3, [r0, #0]
  3476c6:	1c29      	adds	r1, r5, #0
  3476c8:	6898      	ldr	r0, [r3, #8]
  3476ca:	6803      	ldr	r3, [r0, #0]
  3476cc:	6b9b      	ldr	r3, [r3, #56]
  3476ce:	4798      	blx	r3
  3476d0:	23f4      	movs	r3, #244
  3476d2:	009b      	lsls	r3, r3, #2
  3476d4:	58e3      	ldr	r3, [r4, r3]
  3476d6:	1ac0      	subs	r0, r0, r3
  3476d8:	4243      	negs	r3, r0
  3476da:	4158      	adcs	r0, r3
  3476dc:	bd70      	pop	{r4, r5, r6, pc}
