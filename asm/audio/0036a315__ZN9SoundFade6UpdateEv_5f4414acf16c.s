/* _ZN9SoundFade6UpdateEv
 * SoundFade::Update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48140
 * Address: 0x0036a315  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundFade
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48140
 * Status: analysis listing
 */

0036a314 <_ZN9SoundFade6UpdateEv>:
  36a314:	6842      	ldr	r2, [r0, #4]
  36a316:	4b0e      	ldr	r3, [pc, #56]	(36a350 <_ZN9SoundFade6UpdateEv+0x3c>)
  36a318:	3a01      	subs	r2, #1
  36a31a:	447b      	add	r3, pc
  36a31c:	6042      	str	r2, [r0, #4]
  36a31e:	2a00      	cmp	r2, #0
  36a320:	db11      	blt.n	36a346 <_ZN9SoundFade6UpdateEv+0x32>
  36a322:	6881      	ldr	r1, [r0, #8]
  36a324:	2901      	cmp	r1, #1
  36a326:	d002      	beq.n	36a32e <_ZN9SoundFade6UpdateEv+0x1a>
  36a328:	2902      	cmp	r1, #2
  36a32a:	d005      	beq.n	36a338 <_ZN9SoundFade6UpdateEv+0x24>
  36a32c:	4770      	bx	lr
  36a32e:	4909      	ldr	r1, [pc, #36]	(36a354 <_ZN9SoundFade6UpdateEv+0x40>)
  36a330:	5859      	ldr	r1, [r3, r1]
  36a332:	6809      	ldr	r1, [r1, #0]
  36a334:	1a8a      	subs	r2, r1, r2
  36a336:	3201      	adds	r2, #1
  36a338:	4907      	ldr	r1, [pc, #28]	(36a358 <_ZN9SoundFade6UpdateEv+0x44>)
  36a33a:	0092      	lsls	r2, r2, #2
  36a33c:	585b      	ldr	r3, [r3, r1]
  36a33e:	681b      	ldr	r3, [r3, #0]
  36a340:	58d3      	ldr	r3, [r2, r3]
  36a342:	6003      	str	r3, [r0, #0]
  36a344:	e7f2      	b.n	36a32c <_ZN9SoundFade6UpdateEv+0x18>
  36a346:	2300      	movs	r3, #0
  36a348:	6043      	str	r3, [r0, #4]
  36a34a:	6083      	str	r3, [r0, #8]
  36a34c:	e7ee      	b.n	36a32c <_ZN9SoundFade6UpdateEv+0x18>
  36a34e:	46c0      	nop			(mov r8, r8)
  36a350:	0030986a 	.word	0x0030986a
  36a354:	00000b14 	.word	0x00000b14
  36a358:	00001fbc 	.word	0x00001fbc
