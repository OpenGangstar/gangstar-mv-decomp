/* _ZN7Vehicle9startAnimEPN6glitch5scene18ISceneNodeAnimatorEb
 * Vehicle::startAnim(glitch::scene::ISceneNodeAnimator*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51509
 * Address: 0x00346319  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51509
 * Status: analysis listing
 */

00346318 <_ZN7Vehicle9startAnimEPN6glitch5scene18ISceneNodeAnimatorEb>:
  346318:	b570      	push	{r4, r5, r6, lr}
  34631a:	680b      	ldr	r3, [r1, #0]
  34631c:	1c08      	adds	r0, r1, #0
  34631e:	1c15      	adds	r5, r2, #0
  346320:	6c5b      	ldr	r3, [r3, #68]
  346322:	4798      	blx	r3
  346324:	1e04      	subs	r4, r0, #0
  346326:	d009      	beq.n	34633c <_ZN7Vehicle9startAnimEPN6glitch5scene18ISceneNodeAnimatorEb+0x24>
  346328:	6823      	ldr	r3, [r4, #0]
  34632a:	1c20      	adds	r0, r4, #0
  34632c:	1c29      	adds	r1, r5, #0
  34632e:	6c1b      	ldr	r3, [r3, #64]
  346330:	4798      	blx	r3
  346332:	6823      	ldr	r3, [r4, #0]
  346334:	6921      	ldr	r1, [r4, #16]
  346336:	1c20      	adds	r0, r4, #0
  346338:	68db      	ldr	r3, [r3, #12]
  34633a:	4798      	blx	r3
  34633c:	bd70      	pop	{r4, r5, r6, pc}
