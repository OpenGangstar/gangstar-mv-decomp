/* _ZN12SoundManager16lastRadioStationEv
 * SoundManager::lastRadioStation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64037
 * Address: 0x0036f0f9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64037
 * Status: analysis listing
 */

0036f0f8 <_ZN12SoundManager16lastRadioStationEv>:
  36f0f8:	b510      	push	{r4, lr}
  36f0fa:	4b0a      	ldr	r3, [pc, #40]	(36f124 <_ZN12SoundManager16lastRadioStationEv+0x2c>)
  36f0fc:	4a0a      	ldr	r2, [pc, #40]	(36f128 <_ZN12SoundManager16lastRadioStationEv+0x30>)
  36f0fe:	447b      	add	r3, pc
  36f100:	589b      	ldr	r3, [r3, r2]
  36f102:	781b      	ldrb	r3, [r3, #0]
  36f104:	2b00      	cmp	r3, #0
  36f106:	d006      	beq.n	36f116 <_ZN12SoundManager16lastRadioStationEv+0x1e>
  36f108:	238b      	movs	r3, #139
  36f10a:	009b      	lsls	r3, r3, #2
  36f10c:	58c1      	ldr	r1, [r0, r3]
  36f10e:	3901      	subs	r1, #1
  36f110:	d402      	bmi.n	36f118 <_ZN12SoundManager16lastRadioStationEv+0x20>
  36f112:	f7ff ffc7 	bl	36f0a4 <_ZN12SoundManager18changeRadioStationEi>
  36f116:	bd10      	pop	{r4, pc}
  36f118:	239e      	movs	r3, #158
  36f11a:	009b      	lsls	r3, r3, #2
  36f11c:	58c1      	ldr	r1, [r0, r3]
  36f11e:	3901      	subs	r1, #1
  36f120:	e7f7      	b.n	36f112 <_ZN12SoundManager16lastRadioStationEv+0x1a>
  36f122:	46c0      	nop			(mov r8, r8)
  36f124:	00304a86 	.word	0x00304a86
  36f128:	00000a90 	.word	0x00000a90
