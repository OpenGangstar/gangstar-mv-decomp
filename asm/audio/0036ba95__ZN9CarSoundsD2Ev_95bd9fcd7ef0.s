/* _ZN9CarSoundsD2Ev
 * CarSounds::~CarSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51373
 * Address: 0x0036ba95  Size: 0x8a
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51373
 * Status: analysis listing
 */

0036ba94 <_ZN9CarSoundsD2Ev>:
  36ba94:	b570      	push	{r4, r5, r6, lr}
  36ba96:	1c04      	adds	r4, r0, #0
  36ba98:	f7fe fcde 	bl	36a458 <_ZN9CarSounds13StopAllSoundsEv>
  36ba9c:	7923      	ldrb	r3, [r4, #4]
  36ba9e:	2b00      	cmp	r3, #0
  36baa0:	d014      	beq.n	36bacc <_ZN9CarSoundsD2Ev+0x38>
  36baa2:	23f0      	movs	r3, #240
  36baa4:	58e5      	ldr	r5, [r4, r3]
  36baa6:	2d00      	cmp	r5, #0
  36baa8:	d005      	beq.n	36bab6 <_ZN9CarSoundsD2Ev+0x22>
  36baaa:	1c28      	adds	r0, r5, #0
  36baac:	f7fe fc02 	bl	36a2b4 <_ZN9SoundFadeD1Ev>
  36bab0:	1c28      	adds	r0, r5, #0
  36bab2:	f715 fcb7 	bl	281424 <_ZdlPv>
  36bab6:	23d0      	movs	r3, #208
  36bab8:	005b      	lsls	r3, r3, #1
  36baba:	58e5      	ldr	r5, [r4, r3]
  36babc:	2d00      	cmp	r5, #0
  36babe:	d005      	beq.n	36bacc <_ZN9CarSoundsD2Ev+0x38>
  36bac0:	1c28      	adds	r0, r5, #0
  36bac2:	f7fe fbf7 	bl	36a2b4 <_ZN9SoundFadeD1Ev>
  36bac6:	1c28      	adds	r0, r5, #0
  36bac8:	f715 fcac 	bl	281424 <_ZdlPv>
  36bacc:	23f4      	movs	r3, #244
  36bace:	005b      	lsls	r3, r3, #1
  36bad0:	5ce3      	ldrb	r3, [r4, r3]
  36bad2:	2b00      	cmp	r3, #0
  36bad4:	d101      	bne.n	36bada <_ZN9CarSoundsD2Ev+0x46>
  36bad6:	1c20      	adds	r0, r4, #0
  36bad8:	bd70      	pop	{r4, r5, r6, pc}
  36bada:	238b      	movs	r3, #139
  36badc:	009b      	lsls	r3, r3, #2
  36bade:	58e0      	ldr	r0, [r4, r3]
  36bae0:	2800      	cmp	r0, #0
  36bae2:	d001      	beq.n	36bae8 <_ZN9CarSoundsD2Ev+0x54>
  36bae4:	f715 fc98 	bl	281418 <_ZdaPv>
  36bae8:	238b      	movs	r3, #139
  36baea:	009b      	lsls	r3, r3, #2
  36baec:	2200      	movs	r2, #0
  36baee:	50e2      	str	r2, [r4, r3]
  36baf0:	238c      	movs	r3, #140
  36baf2:	009b      	lsls	r3, r3, #2
  36baf4:	58e0      	ldr	r0, [r4, r3]
  36baf6:	2800      	cmp	r0, #0
  36baf8:	d001      	beq.n	36bafe <_ZN9CarSoundsD2Ev+0x6a>
  36bafa:	f715 fc8d 	bl	281418 <_ZdaPv>
  36bafe:	238c      	movs	r3, #140
  36bb00:	009b      	lsls	r3, r3, #2
  36bb02:	2200      	movs	r2, #0
  36bb04:	50e2      	str	r2, [r4, r3]
  36bb06:	238d      	movs	r3, #141
  36bb08:	009b      	lsls	r3, r3, #2
  36bb0a:	58e0      	ldr	r0, [r4, r3]
  36bb0c:	2800      	cmp	r0, #0
  36bb0e:	d001      	beq.n	36bb14 <_ZN9CarSoundsD2Ev+0x80>
  36bb10:	f715 fc82 	bl	281418 <_ZdaPv>
  36bb14:	238d      	movs	r3, #141
  36bb16:	009b      	lsls	r3, r3, #2
  36bb18:	2200      	movs	r2, #0
  36bb1a:	50e2      	str	r2, [r4, r3]
  36bb1c:	e7db      	b.n	36bad6 <_ZN9CarSoundsD2Ev+0x42>
