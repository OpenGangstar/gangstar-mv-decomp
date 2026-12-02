/* _ZN9Character4leanEiff
 * Character::lean(int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69270
 * Address: 0x0030f29d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69270
 * Status: analysis listing
 */

0030f29c <_ZN9Character4leanEiff>:
  30f29c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  30f29e:	1c04      	adds	r4, r0, #0
  30f2a0:	1c1f      	adds	r7, r3, #0
  30f2a2:	1c15      	adds	r5, r2, #0
  30f2a4:	1c0e      	adds	r6, r1, #0
  30f2a6:	f78f ffd1 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30f2aa:	1c21      	adds	r1, r4, #0
  30f2ac:	1c32      	adds	r2, r6, #0
  30f2ae:	312c      	adds	r1, #44
  30f2b0:	f020 fda6 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  30f2b4:	23c0      	movs	r3, #192
  30f2b6:	1c06      	adds	r6, r0, #0
  30f2b8:	009b      	lsls	r3, r3, #2
  30f2ba:	58e4      	ldr	r4, [r4, r3]
  30f2bc:	f78f ffc6 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30f2c0:	1c30      	adds	r0, r6, #0
  30f2c2:	f020 fd49 	bl	32fd58 <_ZN16AnimationManager22getAnimationDescriptorEi>
  30f2c6:	1c2a      	adds	r2, r5, #0
  30f2c8:	6841      	ldr	r1, [r0, #4]
  30f2ca:	1c3b      	adds	r3, r7, #0
  30f2cc:	1c20      	adds	r0, r4, #0
  30f2ce:	f023 fe6d 	bl	332fac <_ZN20AnimatorTreeSelector16setBlend2WeightsEiff>
  30f2d2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
