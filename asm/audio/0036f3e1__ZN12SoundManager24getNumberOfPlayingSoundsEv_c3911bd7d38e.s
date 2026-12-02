/* _ZN12SoundManager24getNumberOfPlayingSoundsEv
 * SoundManager::getNumberOfPlayingSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60928
 * Address: 0x0036f3e1  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60928
 * Status: analysis listing
 */

0036f3e0 <_ZN12SoundManager24getNumberOfPlayingSoundsEv>:
  36f3e0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36f3e2:	4657      	mov	r7, sl
  36f3e4:	4646      	mov	r6, r8
  36f3e6:	b4c0      	push	{r6, r7}
  36f3e8:	238c      	movs	r3, #140
  36f3ea:	009b      	lsls	r3, r3, #2
  36f3ec:	58c3      	ldr	r3, [r0, r3]
  36f3ee:	1c06      	adds	r6, r0, #0
  36f3f0:	079a      	lsls	r2, r3, #30
  36f3f2:	d525      	bpl.n	36f440 <_ZN12SoundManager24getNumberOfPlayingSoundsEv+0x60>
  36f3f4:	2395      	movs	r3, #149
  36f3f6:	009b      	lsls	r3, r3, #2
  36f3f8:	58c2      	ldr	r2, [r0, r3]
  36f3fa:	2a00      	cmp	r2, #0
  36f3fc:	dd20      	ble.n	36f440 <_ZN12SoundManager24getNumberOfPlayingSoundsEv+0x60>
  36f3fe:	2200      	movs	r2, #0
  36f400:	4690      	mov	r8, r2
  36f402:	2500      	movs	r5, #0
  36f404:	469a      	mov	sl, r3
  36f406:	4643      	mov	r3, r8
  36f408:	011f      	lsls	r7, r3, #4
  36f40a:	2400      	movs	r4, #0
  36f40c:	69f2      	ldr	r2, [r6, #28]
  36f40e:	00a3      	lsls	r3, r4, #2
  36f410:	18d3      	adds	r3, r2, r3
  36f412:	59d8      	ldr	r0, [r3, r7]
  36f414:	2800      	cmp	r0, #0
  36f416:	d005      	beq.n	36f424 <_ZN12SoundManager24getNumberOfPlayingSoundsEv+0x44>
  36f418:	f7fe f8e0 	bl	36d5dc <_ZN6CSound9GetStatusEv>
  36f41c:	3804      	subs	r0, #4
  36f41e:	1e43      	subs	r3, r0, #1
  36f420:	4198      	sbcs	r0, r3
  36f422:	182d      	adds	r5, r5, r0
  36f424:	3401      	adds	r4, #1
  36f426:	2c04      	cmp	r4, #4
  36f428:	d1f0      	bne.n	36f40c <_ZN12SoundManager24getNumberOfPlayingSoundsEv+0x2c>
  36f42a:	2301      	movs	r3, #1
  36f42c:	4652      	mov	r2, sl
  36f42e:	4498      	add	r8, r3
  36f430:	58b3      	ldr	r3, [r6, r2]
  36f432:	4543      	cmp	r3, r8
  36f434:	dce7      	bgt.n	36f406 <_ZN12SoundManager24getNumberOfPlayingSoundsEv+0x26>
  36f436:	1c28      	adds	r0, r5, #0
  36f438:	bc0c      	pop	{r2, r3}
  36f43a:	4690      	mov	r8, r2
  36f43c:	469a      	mov	sl, r3
  36f43e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36f440:	2500      	movs	r5, #0
  36f442:	e7f8      	b.n	36f436 <_ZN12SoundManager24getNumberOfPlayingSoundsEv+0x56>
