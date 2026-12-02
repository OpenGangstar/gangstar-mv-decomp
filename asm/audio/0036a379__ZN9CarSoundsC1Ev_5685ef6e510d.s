/* _ZN9CarSoundsC1Ev
 * CarSounds::CarSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50449
 * Address: 0x0036a379  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50449
 * Status: analysis listing
 */

0036a378 <_ZN9CarSoundsC1Ev>:
  36a378:	228b      	movs	r2, #139
  36a37a:	2300      	movs	r3, #0
  36a37c:	0092      	lsls	r2, r2, #2
  36a37e:	5083      	str	r3, [r0, r2]
  36a380:	228c      	movs	r2, #140
  36a382:	0092      	lsls	r2, r2, #2
  36a384:	5083      	str	r3, [r0, r2]
  36a386:	228d      	movs	r2, #141
  36a388:	0092      	lsls	r2, r2, #2
  36a38a:	7103      	strb	r3, [r0, #4]
  36a38c:	6003      	str	r3, [r0, #0]
  36a38e:	5083      	str	r3, [r0, r2]
  36a390:	4770      	bx	lr
