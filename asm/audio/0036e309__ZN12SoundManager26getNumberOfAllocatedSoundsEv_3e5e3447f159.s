/* _ZN12SoundManager26getNumberOfAllocatedSoundsEv
 * SoundManager::getNumberOfAllocatedSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64975
 * Address: 0x0036e309  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64975
 * Status: analysis listing
 */

0036e308 <_ZN12SoundManager26getNumberOfAllocatedSoundsEv>:
  36e308:	b570      	push	{r4, r5, r6, lr}
  36e30a:	2395      	movs	r3, #149
  36e30c:	009b      	lsls	r3, r3, #2
  36e30e:	58c4      	ldr	r4, [r0, r3]
  36e310:	2300      	movs	r3, #0
  36e312:	2c00      	cmp	r4, #0
  36e314:	dd16      	ble.n	36e344 <_ZN12SoundManager26getNumberOfAllocatedSoundsEv+0x3c>
  36e316:	69c5      	ldr	r5, [r0, #28]
  36e318:	2100      	movs	r1, #0
  36e31a:	010a      	lsls	r2, r1, #4
  36e31c:	18aa      	adds	r2, r5, r2
  36e31e:	6810      	ldr	r0, [r2, #0]
  36e320:	3101      	adds	r1, #1
  36e322:	1e46      	subs	r6, r0, #1
  36e324:	41b0      	sbcs	r0, r6
  36e326:	181b      	adds	r3, r3, r0
  36e328:	6850      	ldr	r0, [r2, #4]
  36e32a:	1e46      	subs	r6, r0, #1
  36e32c:	41b0      	sbcs	r0, r6
  36e32e:	181b      	adds	r3, r3, r0
  36e330:	6890      	ldr	r0, [r2, #8]
  36e332:	68d2      	ldr	r2, [r2, #12]
  36e334:	1e46      	subs	r6, r0, #1
  36e336:	41b0      	sbcs	r0, r6
  36e338:	181b      	adds	r3, r3, r0
  36e33a:	1e50      	subs	r0, r2, #1
  36e33c:	4182      	sbcs	r2, r0
  36e33e:	189b      	adds	r3, r3, r2
  36e340:	42a1      	cmp	r1, r4
  36e342:	d1ea      	bne.n	36e31a <_ZN12SoundManager26getNumberOfAllocatedSoundsEv+0x12>
  36e344:	1c18      	adds	r0, r3, #0
  36e346:	bd70      	pop	{r4, r5, r6, pc}
