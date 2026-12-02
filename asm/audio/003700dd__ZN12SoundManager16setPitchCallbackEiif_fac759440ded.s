/* _ZN12SoundManager16setPitchCallbackEiif
 * SoundManager::setPitchCallback(int, int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56782
 * Address: 0x003700dd  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56782
 * Status: analysis listing
 */

003700dc <_ZN12SoundManager16setPitchCallbackEiif>:
  3700dc:	b570      	push	{r4, r5, r6, lr}
  3700de:	4b0a      	ldr	r3, [pc, #40]	(370108 <_ZN12SoundManager16setPitchCallbackEiif+0x2c>)
  3700e0:	1c15      	adds	r5, r2, #0
  3700e2:	4a0a      	ldr	r2, [pc, #40]	(37010c <_ZN12SoundManager16setPitchCallbackEiif+0x30>)
  3700e4:	447b      	add	r3, pc
  3700e6:	1c06      	adds	r6, r0, #0
  3700e8:	589b      	ldr	r3, [r3, r2]
  3700ea:	1c0c      	adds	r4, r1, #0
  3700ec:	781b      	ldrb	r3, [r3, #0]
  3700ee:	2b00      	cmp	r3, #0
  3700f0:	d008      	beq.n	370104 <_ZN12SoundManager16setPitchCallbackEiif+0x28>
  3700f2:	2900      	cmp	r1, #0
  3700f4:	db06      	blt.n	370104 <_ZN12SoundManager16setPitchCallbackEiif+0x28>
  3700f6:	f714 ff51 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3700fa:	1c31      	adds	r1, r6, #0
  3700fc:	1c22      	adds	r2, r4, #0
  3700fe:	1c2b      	adds	r3, r5, #0
  370100:	f7fe fcb8 	bl	36ea74 <_ZN12SoundManager8setPitchEiif>
  370104:	bd70      	pop	{r4, r5, r6, pc}
  370106:	46c0      	nop			(mov r8, r8)
  370108:	00303aa0 	.word	0x00303aa0
  37010c:	00000a90 	.word	0x00000a90
