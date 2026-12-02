/* _ZN12SoundManager11setVelocityEiiRKN6glitch4core8vector3dIfEE
 * SoundManager::setVelocity(int, int, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55811
 * Address: 0x0036e4dd  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55811
 * Status: analysis listing
 */

0036e4dc <_ZN12SoundManager11setVelocityEiiRKN6glitch4core8vector3dIfEE>:
  36e4dc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36e4de:	4f0f      	ldr	r7, [pc, #60]	(36e51c <_ZN12SoundManager11setVelocityEiiRKN6glitch4core8vector3dIfEE+0x40>)
  36e4e0:	1c1e      	adds	r6, r3, #0
  36e4e2:	4b0f      	ldr	r3, [pc, #60]	(36e520 <_ZN12SoundManager11setVelocityEiiRKN6glitch4core8vector3dIfEE+0x44>)
  36e4e4:	447f      	add	r7, pc
  36e4e6:	1c04      	adds	r4, r0, #0
  36e4e8:	58fb      	ldr	r3, [r7, r3]
  36e4ea:	1c15      	adds	r5, r2, #0
  36e4ec:	781b      	ldrb	r3, [r3, #0]
  36e4ee:	2b00      	cmp	r3, #0
  36e4f0:	d004      	beq.n	36e4fc <_ZN12SoundManager11setVelocityEiiRKN6glitch4core8vector3dIfEE+0x20>
  36e4f2:	238c      	movs	r3, #140
  36e4f4:	009b      	lsls	r3, r3, #2
  36e4f6:	58c3      	ldr	r3, [r0, r3]
  36e4f8:	079a      	lsls	r2, r3, #30
  36e4fa:	d400      	bmi.n	36e4fe <_ZN12SoundManager11setVelocityEiiRKN6glitch4core8vector3dIfEE+0x22>
  36e4fc:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36e4fe:	f7ff ff2b 	bl	36e358 <_ZN12SoundManager11_getSoundIdEi>
  36e502:	69e3      	ldr	r3, [r4, #28]
  36e504:	00ad      	lsls	r5, r5, #2
  36e506:	0100      	lsls	r0, r0, #4
  36e508:	195d      	adds	r5, r3, r5
  36e50a:	5828      	ldr	r0, [r5, r0]
  36e50c:	2800      	cmp	r0, #0
  36e50e:	d0f5      	beq.n	36e4fc <_ZN12SoundManager11setVelocityEiiRKN6glitch4core8vector3dIfEE+0x20>
  36e510:	6803      	ldr	r3, [r0, #0]
  36e512:	1c31      	adds	r1, r6, #0
  36e514:	6a9b      	ldr	r3, [r3, #40]
  36e516:	4798      	blx	r3
  36e518:	e7f0      	b.n	36e4fc <_ZN12SoundManager11setVelocityEiiRKN6glitch4core8vector3dIfEE+0x20>
  36e51a:	46c0      	nop			(mov r8, r8)
  36e51c:	003056a0 	.word	0x003056a0
  36e520:	00000a90 	.word	0x00000a90
