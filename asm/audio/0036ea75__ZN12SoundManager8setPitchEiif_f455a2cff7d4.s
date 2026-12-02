/* _ZN12SoundManager8setPitchEiif
 * SoundManager::setPitch(int, int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57557
 * Address: 0x0036ea75  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57557
 * Status: analysis listing
 */

0036ea74 <_ZN12SoundManager8setPitchEiif>:
  36ea74:	b570      	push	{r4, r5, r6, lr}
  36ea76:	4c0c      	ldr	r4, [pc, #48]	(36eaa8 <_ZN12SoundManager8setPitchEiif+0x34>)
  36ea78:	4a0c      	ldr	r2, [pc, #48]	(36eaac <_ZN12SoundManager8setPitchEiif+0x38>)
  36ea7a:	447c      	add	r4, pc
  36ea7c:	58a2      	ldr	r2, [r4, r2]
  36ea7e:	7812      	ldrb	r2, [r2, #0]
  36ea80:	2a00      	cmp	r2, #0
  36ea82:	d005      	beq.n	36ea90 <_ZN12SoundManager8setPitchEiif+0x1c>
  36ea84:	4a0a      	ldr	r2, [pc, #40]	(36eab0 <_ZN12SoundManager8setPitchEiif+0x3c>)
  36ea86:	0048      	lsls	r0, r1, #1
  36ea88:	58a2      	ldr	r2, [r4, r2]
  36ea8a:	5e82      	ldrsh	r2, [r0, r2]
  36ea8c:	2a00      	cmp	r2, #0
  36ea8e:	d100      	bne.n	36ea92 <_ZN12SoundManager8setPitchEiif+0x1e>
  36ea90:	bd70      	pop	{r4, r5, r6, pc}
  36ea92:	4a08      	ldr	r2, [pc, #32]	(36eab4 <_ZN12SoundManager8setPitchEiif+0x40>)
  36ea94:	0088      	lsls	r0, r1, #2
  36ea96:	58a2      	ldr	r2, [r4, r2]
  36ea98:	5083      	str	r3, [r0, r2]
  36ea9a:	1c08      	adds	r0, r1, #0
  36ea9c:	1c1a      	adds	r2, r3, #0
  36ea9e:	2100      	movs	r1, #0
  36eaa0:	f005 fb4c 	bl	37413c <nativeSetPitch>
  36eaa4:	e7f4      	b.n	36ea90 <_ZN12SoundManager8setPitchEiif+0x1c>
  36eaa6:	46c0      	nop			(mov r8, r8)
  36eaa8:	0030510a 	.word	0x0030510a
  36eaac:	00000a90 	.word	0x00000a90
  36eab0:	000012a4 	.word	0x000012a4
  36eab4:	000012b4 	.word	0x000012b4
