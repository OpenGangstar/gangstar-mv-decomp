/* _ZN7Vehicle21setTransitionCallbackEPN6glitch5scene10ISceneNodeE
 * Vehicle::setTransitionCallback(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68444
 * Address: 0x0034771d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68444
 * Status: analysis listing
 */

0034771c <_ZN7Vehicle21setTransitionCallbackEPN6glitch5scene10ISceneNodeE>:
  34771c:	b570      	push	{r4, r5, r6, lr}
  34771e:	4d08      	ldr	r5, [pc, #32]	(347740 <_ZN7Vehicle21setTransitionCallbackEPN6glitch5scene10ISceneNodeE+0x24>)
  347720:	1c06      	adds	r6, r0, #0
  347722:	447d      	add	r5, pc
  347724:	f7ff ffdc 	bl	3476e0 <_ZN7Vehicle11getTimelineEPN6glitch5scene10ISceneNodeE>
  347728:	1e04      	subs	r4, r0, #0
  34772a:	d008      	beq.n	34773e <_ZN7Vehicle21setTransitionCallbackEPN6glitch5scene10ISceneNodeE+0x22>
  34772c:	6823      	ldr	r3, [r4, #0]
  34772e:	1c20      	adds	r0, r4, #0
  347730:	2100      	movs	r1, #0
  347732:	6c1b      	ldr	r3, [r3, #64]
  347734:	4798      	blx	r3
  347736:	4b03      	ldr	r3, [pc, #12]	(347744 <_ZN7Vehicle21setTransitionCallbackEPN6glitch5scene10ISceneNodeE+0x28>)
  347738:	60e6      	str	r6, [r4, #12]
  34773a:	58eb      	ldr	r3, [r5, r3]
  34773c:	60a3      	str	r3, [r4, #8]
  34773e:	bd70      	pop	{r4, r5, r6, pc}
  347740:	0032c462 	.word	0x0032c462
  347744:	000033e8 	.word	0x000033e8
