/* _ZN12SoundManager16nextRadioStationEv
 * SoundManager::nextRadioStation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52206
 * Address: 0x0036f12d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52206
 * Status: analysis listing
 */

0036f12c <_ZN12SoundManager16nextRadioStationEv>:
  36f12c:	b510      	push	{r4, lr}
  36f12e:	4b0c      	ldr	r3, [pc, #48]	(36f160 <_ZN12SoundManager16nextRadioStationEv+0x34>)
  36f130:	4a0c      	ldr	r2, [pc, #48]	(36f164 <_ZN12SoundManager16nextRadioStationEv+0x38>)
  36f132:	447b      	add	r3, pc
  36f134:	589b      	ldr	r3, [r3, r2]
  36f136:	781b      	ldrb	r3, [r3, #0]
  36f138:	2b00      	cmp	r3, #0
  36f13a:	d010      	beq.n	36f15e <_ZN12SoundManager16nextRadioStationEv+0x32>
  36f13c:	238c      	movs	r3, #140
  36f13e:	009b      	lsls	r3, r3, #2
  36f140:	58c3      	ldr	r3, [r0, r3]
  36f142:	07da      	lsls	r2, r3, #31
  36f144:	d50b      	bpl.n	36f15e <_ZN12SoundManager16nextRadioStationEv+0x32>
  36f146:	238b      	movs	r3, #139
  36f148:	009b      	lsls	r3, r3, #2
  36f14a:	58c1      	ldr	r1, [r0, r3]
  36f14c:	239e      	movs	r3, #158
  36f14e:	009b      	lsls	r3, r3, #2
  36f150:	58c3      	ldr	r3, [r0, r3]
  36f152:	3101      	adds	r1, #1
  36f154:	4299      	cmp	r1, r3
  36f156:	db00      	blt.n	36f15a <_ZN12SoundManager16nextRadioStationEv+0x2e>
  36f158:	2100      	movs	r1, #0
  36f15a:	f7ff ffa3 	bl	36f0a4 <_ZN12SoundManager18changeRadioStationEi>
  36f15e:	bd10      	pop	{r4, pc}
  36f160:	00304a52 	.word	0x00304a52
  36f164:	00000a90 	.word	0x00000a90
