/* _ZN9Character15stopParticlesFXEPN6glitch5scene10ISceneNodeE
 * Character::stopParticlesFX(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66349
 * Address: 0x0030e501  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66349
 * Status: analysis listing
 */

0030e500 <_ZN9Character15stopParticlesFXEPN6glitch5scene10ISceneNodeE>:
  30e500:	b510      	push	{r4, lr}
  30e502:	1e04      	subs	r4, r0, #0
  30e504:	d00a      	beq.n	30e51c <_ZN9Character15stopParticlesFXEPN6glitch5scene10ISceneNodeE+0x1c>
  30e506:	1c20      	adds	r0, r4, #0
  30e508:	f0da fff4 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  30e50c:	6803      	ldr	r3, [r0, #0]
  30e50e:	6898      	ldr	r0, [r3, #8]
  30e510:	6803      	ldr	r3, [r0, #0]
  30e512:	6c5b      	ldr	r3, [r3, #68]
  30e514:	4798      	blx	r3
  30e516:	1c21      	adds	r1, r4, #0
  30e518:	f7fe f9a4 	bl	30c864 <_Z19particlesFXCallbackPN6glitch5scene19ITimelineControllerEPv>
  30e51c:	bd10      	pop	{r4, pc}
