/* _Z23BloodSplashAnimCallbackPN6glitch5scene19ITimelineControllerEPv
 * BloodSplashAnimCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68245
 * Address: 0x0030e4d9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:BloodSplashAnimCallback; source-marker subsystem differs:characters
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68245
 * Status: analysis listing
 */

0030e4d8 <_Z23BloodSplashAnimCallbackPN6glitch5scene19ITimelineControllerEPv>:
  30e4d8:	b510      	push	{r4, lr}
  30e4da:	1c08      	adds	r0, r1, #0
  30e4dc:	f0db f80a 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  30e4e0:	6803      	ldr	r3, [r0, #0]
  30e4e2:	6898      	ldr	r0, [r3, #8]
  30e4e4:	6803      	ldr	r3, [r0, #0]
  30e4e6:	6c5b      	ldr	r3, [r3, #68]
  30e4e8:	4798      	blx	r3
  30e4ea:	6803      	ldr	r3, [r0, #0]
  30e4ec:	1c04      	adds	r4, r0, #0
  30e4ee:	6901      	ldr	r1, [r0, #16]
  30e4f0:	68db      	ldr	r3, [r3, #12]
  30e4f2:	4798      	blx	r3
  30e4f4:	6823      	ldr	r3, [r4, #0]
  30e4f6:	1c20      	adds	r0, r4, #0
  30e4f8:	2100      	movs	r1, #0
  30e4fa:	6c9b      	ldr	r3, [r3, #72]
  30e4fc:	4798      	blx	r3
  30e4fe:	bd10      	pop	{r4, pc}
