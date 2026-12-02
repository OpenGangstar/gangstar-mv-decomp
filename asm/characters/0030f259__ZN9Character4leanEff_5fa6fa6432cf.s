/* _ZN9Character4leanEff
 * Character::lean(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69298
 * Address: 0x0030f259  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69298
 * Status: analysis listing
 */

0030f258 <_ZN9Character4leanEff>:
  30f258:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  30f25a:	1c05      	adds	r5, r0, #0
  30f25c:	352c      	adds	r5, #44
  30f25e:	1c04      	adds	r4, r0, #0
  30f260:	1c0e      	adds	r6, r1, #0
  30f262:	1c28      	adds	r0, r5, #0
  30f264:	2102      	movs	r1, #2
  30f266:	1c17      	adds	r7, r2, #0
  30f268:	f026 f9d6 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30f26c:	2800      	cmp	r0, #0
  30f26e:	d103      	bne.n	30f278 <_ZN9Character4leanEff+0x20>
  30f270:	4b09      	ldr	r3, [pc, #36]	(30f298 <_ZN9Character4leanEff+0x40>)
  30f272:	58e3      	ldr	r3, [r4, r3]
  30f274:	2b00      	cmp	r3, #0
  30f276:	d000      	beq.n	30f27a <_ZN9Character4leanEff+0x22>
  30f278:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  30f27a:	f78f ffe7 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30f27e:	1c29      	adds	r1, r5, #0
  30f280:	229c      	movs	r2, #156
  30f282:	f020 fdbd 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  30f286:	23c0      	movs	r3, #192
  30f288:	009b      	lsls	r3, r3, #2
  30f28a:	1c01      	adds	r1, r0, #0
  30f28c:	1c32      	adds	r2, r6, #0
  30f28e:	58e0      	ldr	r0, [r4, r3]
  30f290:	1c3b      	adds	r3, r7, #0
  30f292:	f023 fe8b 	bl	332fac <_ZN20AnimatorTreeSelector16setBlend2WeightsEiff>
  30f296:	e7ef      	b.n	30f278 <_ZN9Character4leanEff+0x20>
  30f298:	0000064c 	.word	0x0000064c
