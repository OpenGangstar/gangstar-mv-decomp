/* _ZN11Application16startSoundThreadEv
 * Application::startSoundThread()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54133
 * Address: 0x002855f9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54133
 * Status: analysis listing
 */

002855f8 <_ZN11Application16startSoundThreadEv>:
  2855f8:	b570      	push	{r4, r5, r6, lr}
  2855fa:	4d0d      	ldr	r5, [pc, #52]	(285630 <_ZN11Application16startSoundThreadEv+0x38>)
  2855fc:	1c04      	adds	r4, r0, #0
  2855fe:	5d43      	ldrb	r3, [r0, r5]
  285600:	2b00      	cmp	r3, #0
  285602:	d106      	bne.n	285612 <_ZN11Application16startSoundThreadEv+0x1a>
  285604:	4b0b      	ldr	r3, [pc, #44]	(285634 <_ZN11Application16startSoundThreadEv+0x3c>)
  285606:	5ce2      	ldrb	r2, [r4, r3]
  285608:	2a00      	cmp	r2, #0
  28560a:	d101      	bne.n	285610 <_ZN11Application16startSoundThreadEv+0x18>
  28560c:	2201      	movs	r2, #1
  28560e:	54e2      	strb	r2, [r4, r3]
  285610:	bd70      	pop	{r4, r5, r6, pc}
  285612:	f7ff fcc3 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  285616:	f0ea f8ff 	bl	36f818 <_ZN12SoundManager4initEv>
  28561a:	f7ff fcbf 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  28561e:	1c01      	adds	r1, r0, #0
  285620:	1c20      	adds	r0, r4, #0
  285622:	f7ff ffcd 	bl	2855c0 <_ZN11Application17RegisterForUpdateEP10IUpdatable>
  285626:	f0c6 fcdd 	bl	34bfe4 <_ZN7Vehicle26RegisterCarSoundsCallbacksEv>
  28562a:	2300      	movs	r3, #0
  28562c:	5563      	strb	r3, [r4, r5]
  28562e:	e7e9      	b.n	285604 <_ZN11Application16startSoundThreadEv+0xc>
  285630:	00017a01 	.word	0x00017a01
  285634:	00017a08 	.word	0x00017a08
