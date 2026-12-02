/* _ZN7Vehicle11getTimelineEPN6glitch5scene10ISceneNodeE
 * Vehicle::getTimeline(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49635
 * Address: 0x003476e1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49635
 * Status: analysis listing
 */

003476e0 <_ZN7Vehicle11getTimelineEPN6glitch5scene10ISceneNodeE>:
  3476e0:	b510      	push	{r4, lr}
  3476e2:	1c08      	adds	r0, r1, #0
  3476e4:	f0a1 ff06 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  3476e8:	6801      	ldr	r1, [r0, #0]
  3476ea:	1c02      	adds	r2, r0, #0
  3476ec:	2000      	movs	r0, #0
  3476ee:	1c0b      	adds	r3, r1, #0
  3476f0:	4291      	cmp	r1, r2
  3476f2:	d006      	beq.n	347702 <_ZN7Vehicle11getTimelineEPN6glitch5scene10ISceneNodeE+0x22>
  3476f4:	681b      	ldr	r3, [r3, #0]
  3476f6:	429a      	cmp	r2, r3
  3476f8:	d1fc      	bne.n	3476f4 <_ZN7Vehicle11getTimelineEPN6glitch5scene10ISceneNodeE+0x14>
  3476fa:	6888      	ldr	r0, [r1, #8]
  3476fc:	6803      	ldr	r3, [r0, #0]
  3476fe:	6c5b      	ldr	r3, [r3, #68]
  347700:	4798      	blx	r3
  347702:	bd10      	pop	{r4, pc}
