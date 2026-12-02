/* _ZN9CarSoundsC2Ev
 * CarSounds::CarSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59525
 * Address: 0x0036a35d  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59525
 * Status: analysis listing
 */

0036a35c <_ZN9CarSoundsC2Ev>:
  36a35c:	228b      	movs	r2, #139
  36a35e:	2300      	movs	r3, #0
  36a360:	0092      	lsls	r2, r2, #2
  36a362:	5083      	str	r3, [r0, r2]
  36a364:	228c      	movs	r2, #140
  36a366:	0092      	lsls	r2, r2, #2
  36a368:	5083      	str	r3, [r0, r2]
  36a36a:	228d      	movs	r2, #141
  36a36c:	0092      	lsls	r2, r2, #2
  36a36e:	7103      	strb	r3, [r0, #4]
  36a370:	6003      	str	r3, [r0, #0]
  36a372:	5083      	str	r3, [r0, r2]
  36a374:	4770      	bx	lr
