/* _Z22FireSplashAnimCallbackPN6glitch5scene19ITimelineControllerEPv
 * FireSplashAnimCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68411
 * Address: 0x0030e4b1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:FireSplashAnimCallback; source-marker subsystem differs:characters
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68411
 * Status: analysis listing
 */

0030e4b0 <_Z22FireSplashAnimCallbackPN6glitch5scene19ITimelineControllerEPv>:
  30e4b0:	b510      	push	{r4, lr}
  30e4b2:	1c08      	adds	r0, r1, #0
  30e4b4:	f0db f81e 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  30e4b8:	6803      	ldr	r3, [r0, #0]
  30e4ba:	6898      	ldr	r0, [r3, #8]
  30e4bc:	6803      	ldr	r3, [r0, #0]
  30e4be:	6c5b      	ldr	r3, [r3, #68]
  30e4c0:	4798      	blx	r3
  30e4c2:	6803      	ldr	r3, [r0, #0]
  30e4c4:	1c04      	adds	r4, r0, #0
  30e4c6:	6901      	ldr	r1, [r0, #16]
  30e4c8:	68db      	ldr	r3, [r3, #12]
  30e4ca:	4798      	blx	r3
  30e4cc:	6823      	ldr	r3, [r4, #0]
  30e4ce:	1c20      	adds	r0, r4, #0
  30e4d0:	2100      	movs	r1, #0
  30e4d2:	6c9b      	ldr	r3, [r3, #72]
  30e4d4:	4798      	blx	r3
  30e4d6:	bd10      	pop	{r4, pc}
