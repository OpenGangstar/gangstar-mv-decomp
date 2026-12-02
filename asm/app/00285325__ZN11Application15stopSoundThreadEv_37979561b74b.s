/* _ZN11Application15stopSoundThreadEv
 * Application::stopSoundThread()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61155
 * Address: 0x00285325  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61155
 * Status: analysis listing
 */

00285324 <_ZN11Application15stopSoundThreadEv>:
  285324:	b570      	push	{r4, r5, r6, lr}
  285326:	4c06      	ldr	r4, [pc, #24]	(285340 <_ZN11Application15stopSoundThreadEv+0x1c>)
  285328:	1c05      	adds	r5, r0, #0
  28532a:	5d03      	ldrb	r3, [r0, r4]
  28532c:	2b00      	cmp	r3, #0
  28532e:	d005      	beq.n	28533c <_ZN11Application15stopSoundThreadEv+0x18>
  285330:	f7ff fe34 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  285334:	f0e9 faea 	bl	36e90c <_ZN12SoundManager15stopLowFpsMusicEv>
  285338:	2300      	movs	r3, #0
  28533a:	552b      	strb	r3, [r5, r4]
  28533c:	bd70      	pop	{r4, r5, r6, pc}
  28533e:	46c0      	nop			(mov r8, r8)
  285340:	00017a08 	.word	0x00017a08
