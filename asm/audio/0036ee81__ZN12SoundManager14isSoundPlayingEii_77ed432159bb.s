/* _ZN12SoundManager14isSoundPlayingEii
 * SoundManager::isSoundPlaying(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70926
 * Address: 0x0036ee81  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70926
 * Status: analysis listing
 */

0036ee80 <_ZN12SoundManager14isSoundPlayingEii>:
  36ee80:	b570      	push	{r4, r5, r6, lr}
  36ee82:	4b11      	ldr	r3, [pc, #68]	(36eec8 <_ZN12SoundManager14isSoundPlayingEii+0x48>)
  36ee84:	4a11      	ldr	r2, [pc, #68]	(36eecc <_ZN12SoundManager14isSoundPlayingEii+0x4c>)
  36ee86:	447b      	add	r3, pc
  36ee88:	589a      	ldr	r2, [r3, r2]
  36ee8a:	7812      	ldrb	r2, [r2, #0]
  36ee8c:	2a00      	cmp	r2, #0
  36ee8e:	d015      	beq.n	36eebc <_ZN12SoundManager14isSoundPlayingEii+0x3c>
  36ee90:	4a0f      	ldr	r2, [pc, #60]	(36eed0 <_ZN12SoundManager14isSoundPlayingEii+0x50>)
  36ee92:	589c      	ldr	r4, [r3, r2]
  36ee94:	008a      	lsls	r2, r1, #2
  36ee96:	5914      	ldr	r4, [r2, r4]
  36ee98:	2c00      	cmp	r4, #0
  36ee9a:	dd11      	ble.n	36eec0 <_ZN12SoundManager14isSoundPlayingEii+0x40>
  36ee9c:	490d      	ldr	r1, [pc, #52]	(36eed4 <_ZN12SoundManager14isSoundPlayingEii+0x54>)
  36ee9e:	5859      	ldr	r1, [r3, r1]
  36eea0:	5853      	ldr	r3, [r2, r1]
  36eea2:	1c5d      	adds	r5, r3, #1
  36eea4:	d008      	beq.n	36eeb8 <_ZN12SoundManager14isSoundPlayingEii+0x38>
  36eea6:	6940      	ldr	r0, [r0, #20]
  36eea8:	191c      	adds	r4, r3, r4
  36eeaa:	4284      	cmp	r4, r0
  36eeac:	da04      	bge.n	36eeb8 <_ZN12SoundManager14isSoundPlayingEii+0x38>
  36eeae:	2301      	movs	r3, #1
  36eeb0:	425b      	negs	r3, r3
  36eeb2:	5053      	str	r3, [r2, r1]
  36eeb4:	2000      	movs	r0, #0
  36eeb6:	bd70      	pop	{r4, r5, r6, pc}
  36eeb8:	2001      	movs	r0, #1
  36eeba:	e7fc      	b.n	36eeb6 <_ZN12SoundManager14isSoundPlayingEii+0x36>
  36eebc:	2000      	movs	r0, #0
  36eebe:	e7fa      	b.n	36eeb6 <_ZN12SoundManager14isSoundPlayingEii+0x36>
  36eec0:	1c08      	adds	r0, r1, #0
  36eec2:	f005 fa29 	bl	374318 <nativeIsMediaPlaying>
  36eec6:	e7f6      	b.n	36eeb6 <_ZN12SoundManager14isSoundPlayingEii+0x36>
  36eec8:	00304cfe 	.word	0x00304cfe
  36eecc:	00000a90 	.word	0x00000a90
  36eed0:	00002ccc 	.word	0x00002ccc
  36eed4:	00001c7c 	.word	0x00001c7c
