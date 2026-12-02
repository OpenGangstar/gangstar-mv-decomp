/* _ZN12SoundManager11_getSoundIdEi
 * SoundManager::_getSoundId(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67199
 * Address: 0x0036e359  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67199
 * Status: analysis listing
 */

0036e358 <_ZN12SoundManager11_getSoundIdEi>:
  36e358:	2296      	movs	r2, #150
  36e35a:	0092      	lsls	r2, r2, #2
  36e35c:	5882      	ldr	r2, [r0, r2]
  36e35e:	1c03      	adds	r3, r0, #0
  36e360:	1a88      	subs	r0, r1, r2
  36e362:	d502      	bpl.n	36e36a <_ZN12SoundManager11_getSoundIdEi+0x12>
  36e364:	2001      	movs	r0, #1
  36e366:	4240      	negs	r0, r0
  36e368:	4770      	bx	lr
  36e36a:	2295      	movs	r2, #149
  36e36c:	0092      	lsls	r2, r2, #2
  36e36e:	589b      	ldr	r3, [r3, r2]
  36e370:	4298      	cmp	r0, r3
  36e372:	dbf9      	blt.n	36e368 <_ZN12SoundManager11_getSoundIdEi+0x10>
  36e374:	e7f6      	b.n	36e364 <_ZN12SoundManager11_getSoundIdEi+0xc>
