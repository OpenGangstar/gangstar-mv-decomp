/* _ZN12SoundManager15useBuiltInRadioEv
 * SoundManager::useBuiltInRadio()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69137
 * Address: 0x0036e29d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69137
 * Status: analysis listing
 */

0036e29c <_ZN12SoundManager15useBuiltInRadioEv>:
  36e29c:	238e      	movs	r3, #142
  36e29e:	2202      	movs	r2, #2
  36e2a0:	009b      	lsls	r3, r3, #2
  36e2a2:	4252      	negs	r2, r2
  36e2a4:	50c2      	str	r2, [r0, r3]
  36e2a6:	238c      	movs	r3, #140
  36e2a8:	009b      	lsls	r3, r3, #2
  36e2aa:	58c2      	ldr	r2, [r0, r3]
  36e2ac:	2120      	movs	r1, #32
  36e2ae:	438a      	bics	r2, r1
  36e2b0:	50c2      	str	r2, [r0, r3]
  36e2b2:	4770      	bx	lr
