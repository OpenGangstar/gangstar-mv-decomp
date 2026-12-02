/* _ZN12SoundManager17stopSoundCallbackEii
 * SoundManager::stopSoundCallback(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60925
 * Address: 0x0037016d  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60925
 * Status: analysis listing
 */

0037016c <_ZN12SoundManager17stopSoundCallbackEii>:
  37016c:	b570      	push	{r4, r5, r6, lr}
  37016e:	4b0d      	ldr	r3, [pc, #52]	(3701a4 <_ZN12SoundManager17stopSoundCallbackEii+0x38>)
  370170:	4a0d      	ldr	r2, [pc, #52]	(3701a8 <_ZN12SoundManager17stopSoundCallbackEii+0x3c>)
  370172:	1c05      	adds	r5, r0, #0
  370174:	447b      	add	r3, pc
  370176:	589b      	ldr	r3, [r3, r2]
  370178:	1c0c      	adds	r4, r1, #0
  37017a:	781b      	ldrb	r3, [r3, #0]
  37017c:	2b00      	cmp	r3, #0
  37017e:	d00f      	beq.n	3701a0 <_ZN12SoundManager17stopSoundCallbackEii+0x34>
  370180:	2900      	cmp	r1, #0
  370182:	db0d      	blt.n	3701a0 <_ZN12SoundManager17stopSoundCallbackEii+0x34>
  370184:	f714 ff0a 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  370188:	1c29      	adds	r1, r5, #0
  37018a:	1c22      	adds	r2, r4, #0
  37018c:	2300      	movs	r3, #0
  37018e:	f7fe f94b 	bl	36e428 <_ZN12SoundManager9setVolumeEiif>
  370192:	f714 ff03 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  370196:	1c29      	adds	r1, r5, #0
  370198:	1c22      	adds	r2, r4, #0
  37019a:	2300      	movs	r3, #0
  37019c:	f7ff fa58 	bl	36f650 <_ZN12SoundManager4stopEiif>
  3701a0:	bd70      	pop	{r4, r5, r6, pc}
  3701a2:	46c0      	nop			(mov r8, r8)
  3701a4:	00303a10 	.word	0x00303a10
  3701a8:	00000a90 	.word	0x00000a90
