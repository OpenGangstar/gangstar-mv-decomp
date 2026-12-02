/* _ZN9CarSoundsD1Ev
 * CarSounds::~CarSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46303
 * Address: 0x0036ba09  Size: 0x8a
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46303
 * Status: analysis listing
 */

0036ba08 <_ZN9CarSoundsD1Ev>:
  36ba08:	b570      	push	{r4, r5, r6, lr}
  36ba0a:	1c04      	adds	r4, r0, #0
  36ba0c:	f7fe fd24 	bl	36a458 <_ZN9CarSounds13StopAllSoundsEv>
  36ba10:	7923      	ldrb	r3, [r4, #4]
  36ba12:	2b00      	cmp	r3, #0
  36ba14:	d014      	beq.n	36ba40 <_ZN9CarSoundsD1Ev+0x38>
  36ba16:	23f0      	movs	r3, #240
  36ba18:	58e5      	ldr	r5, [r4, r3]
  36ba1a:	2d00      	cmp	r5, #0
  36ba1c:	d005      	beq.n	36ba2a <_ZN9CarSoundsD1Ev+0x22>
  36ba1e:	1c28      	adds	r0, r5, #0
  36ba20:	f7fe fc48 	bl	36a2b4 <_ZN9SoundFadeD1Ev>
  36ba24:	1c28      	adds	r0, r5, #0
  36ba26:	f715 fcfd 	bl	281424 <_ZdlPv>
  36ba2a:	23d0      	movs	r3, #208
  36ba2c:	005b      	lsls	r3, r3, #1
  36ba2e:	58e5      	ldr	r5, [r4, r3]
  36ba30:	2d00      	cmp	r5, #0
  36ba32:	d005      	beq.n	36ba40 <_ZN9CarSoundsD1Ev+0x38>
  36ba34:	1c28      	adds	r0, r5, #0
  36ba36:	f7fe fc3d 	bl	36a2b4 <_ZN9SoundFadeD1Ev>
  36ba3a:	1c28      	adds	r0, r5, #0
  36ba3c:	f715 fcf2 	bl	281424 <_ZdlPv>
  36ba40:	23f4      	movs	r3, #244
  36ba42:	005b      	lsls	r3, r3, #1
  36ba44:	5ce3      	ldrb	r3, [r4, r3]
  36ba46:	2b00      	cmp	r3, #0
  36ba48:	d101      	bne.n	36ba4e <_ZN9CarSoundsD1Ev+0x46>
  36ba4a:	1c20      	adds	r0, r4, #0
  36ba4c:	bd70      	pop	{r4, r5, r6, pc}
  36ba4e:	238b      	movs	r3, #139
  36ba50:	009b      	lsls	r3, r3, #2
  36ba52:	58e0      	ldr	r0, [r4, r3]
  36ba54:	2800      	cmp	r0, #0
  36ba56:	d001      	beq.n	36ba5c <_ZN9CarSoundsD1Ev+0x54>
  36ba58:	f715 fcde 	bl	281418 <_ZdaPv>
  36ba5c:	238b      	movs	r3, #139
  36ba5e:	009b      	lsls	r3, r3, #2
  36ba60:	2200      	movs	r2, #0
  36ba62:	50e2      	str	r2, [r4, r3]
  36ba64:	238c      	movs	r3, #140
  36ba66:	009b      	lsls	r3, r3, #2
  36ba68:	58e0      	ldr	r0, [r4, r3]
  36ba6a:	2800      	cmp	r0, #0
  36ba6c:	d001      	beq.n	36ba72 <_ZN9CarSoundsD1Ev+0x6a>
  36ba6e:	f715 fcd3 	bl	281418 <_ZdaPv>
  36ba72:	238c      	movs	r3, #140
  36ba74:	009b      	lsls	r3, r3, #2
  36ba76:	2200      	movs	r2, #0
  36ba78:	50e2      	str	r2, [r4, r3]
  36ba7a:	238d      	movs	r3, #141
  36ba7c:	009b      	lsls	r3, r3, #2
  36ba7e:	58e0      	ldr	r0, [r4, r3]
  36ba80:	2800      	cmp	r0, #0
  36ba82:	d001      	beq.n	36ba88 <_ZN9CarSoundsD1Ev+0x80>
  36ba84:	f715 fcc8 	bl	281418 <_ZdaPv>
  36ba88:	238d      	movs	r3, #141
  36ba8a:	009b      	lsls	r3, r3, #2
  36ba8c:	2200      	movs	r2, #0
  36ba8e:	50e2      	str	r2, [r4, r3]
  36ba90:	e7db      	b.n	36ba4a <_ZN9CarSoundsD1Ev+0x42>
