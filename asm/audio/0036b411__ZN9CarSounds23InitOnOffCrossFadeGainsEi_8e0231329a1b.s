/* _ZN9CarSounds23InitOnOffCrossFadeGainsEi
 * CarSounds::InitOnOffCrossFadeGains(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58941
 * Address: 0x0036b411  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58941
 * Status: analysis listing
 */

0036b410 <_ZN9CarSounds23InitOnOffCrossFadeGainsEi>:
  36b410:	b510      	push	{r4, lr}
  36b412:	4b0b      	ldr	r3, [pc, #44]	(36b440 <_ZN9CarSounds23InitOnOffCrossFadeGainsEi+0x30>)
  36b414:	4a0b      	ldr	r2, [pc, #44]	(36b444 <_ZN9CarSounds23InitOnOffCrossFadeGainsEi+0x34>)
  36b416:	2101      	movs	r1, #1
  36b418:	447b      	add	r3, pc
  36b41a:	589a      	ldr	r2, [r3, r2]
  36b41c:	7011      	strb	r1, [r2, #0]
  36b41e:	4a0a      	ldr	r2, [pc, #40]	(36b448 <_ZN9CarSounds23InitOnOffCrossFadeGainsEi+0x38>)
  36b420:	589b      	ldr	r3, [r3, r2]
  36b422:	6018      	str	r0, [r3, #0]
  36b424:	2800      	cmp	r0, #0
  36b426:	db07      	blt.n	36b438 <_ZN9CarSounds23InitOnOffCrossFadeGainsEi+0x28>
  36b428:	280a      	cmp	r0, #10
  36b42a:	dd02      	ble.n	36b432 <_ZN9CarSounds23InitOnOffCrossFadeGainsEi+0x22>
  36b42c:	220a      	movs	r2, #10
  36b42e:	601a      	str	r2, [r3, #0]
  36b430:	200a      	movs	r0, #10
  36b432:	f7ff ff91 	bl	36b358 <_ZN9SoundFade13InitFadeGainsEi>
  36b436:	bd10      	pop	{r4, pc}
  36b438:	2200      	movs	r2, #0
  36b43a:	601a      	str	r2, [r3, #0]
  36b43c:	2000      	movs	r0, #0
  36b43e:	e7f8      	b.n	36b432 <_ZN9CarSounds23InitOnOffCrossFadeGainsEi+0x22>
  36b440:	0030876c 	.word	0x0030876c
  36b444:	00002914 	.word	0x00002914
  36b448:	00002c18 	.word	0x00002c18
