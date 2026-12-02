/* _ZN9CarSounds17InterpolateLinearEiiiff
 * CarSounds::InterpolateLinear(int, int, int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57295
 * Address: 0x0036a415  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57295
 * Status: analysis listing
 */

0036a414 <_ZN9CarSounds17InterpolateLinearEiiiff>:
  36a414:	b5f0      	push	{r4, r5, r6, r7, lr}
  36a416:	4647      	mov	r7, r8
  36a418:	b480      	push	{r7}
  36a41a:	1c16      	adds	r6, r2, #0
  36a41c:	9a06      	ldr	r2, [sp, #24]
  36a41e:	1a58      	subs	r0, r3, r1
  36a420:	1c0c      	adds	r4, r1, #0
  36a422:	4690      	mov	r8, r2
  36a424:	f714 ecb4 	blx	27ed90 <_stack+0x1fed90>
  36a428:	4641      	mov	r1, r8
  36a42a:	1c07      	adds	r7, r0, #0
  36a42c:	9807      	ldr	r0, [sp, #28]
  36a42e:	f714 ea3a 	blx	27e8a4 <_stack+0x1fe8a4>
  36a432:	1c05      	adds	r5, r0, #0
  36a434:	1b30      	subs	r0, r6, r4
  36a436:	f714 ecac 	blx	27ed90 <_stack+0x1fed90>
  36a43a:	1c01      	adds	r1, r0, #0
  36a43c:	1c28      	adds	r0, r5, #0
  36a43e:	f714 ee3a 	blx	27f0b4 <_stack+0x1ff0b4>
  36a442:	1c01      	adds	r1, r0, #0
  36a444:	1c38      	adds	r0, r7, #0
  36a446:	f714 eea2 	blx	27f18c <_stack+0x1ff18c>
  36a44a:	4641      	mov	r1, r8
  36a44c:	f714 edc6 	blx	27efdc <_stack+0x1fefdc>
  36a450:	bc04      	pop	{r2}
  36a452:	4690      	mov	r8, r2
  36a454:	bdf0      	pop	{r4, r5, r6, r7, pc}
