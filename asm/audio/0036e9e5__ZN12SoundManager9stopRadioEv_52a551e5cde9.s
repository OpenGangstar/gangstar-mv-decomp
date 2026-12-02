/* _ZN12SoundManager9stopRadioEv
 * SoundManager::stopRadio()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60369
 * Address: 0x0036e9e5  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60369
 * Status: analysis listing
 */

0036e9e4 <_ZN12SoundManager9stopRadioEv>:
  36e9e4:	b5f0      	push	{r4, r5, r6, r7, lr}
  36e9e6:	4c1d      	ldr	r4, [pc, #116]	(36ea5c <_ZN12SoundManager9stopRadioEv+0x78>)
  36e9e8:	4b1d      	ldr	r3, [pc, #116]	(36ea60 <_ZN12SoundManager9stopRadioEv+0x7c>)
  36e9ea:	b083      	sub	sp, #12
  36e9ec:	447c      	add	r4, pc
  36e9ee:	58e3      	ldr	r3, [r4, r3]
  36e9f0:	1c05      	adds	r5, r0, #0
  36e9f2:	781b      	ldrb	r3, [r3, #0]
  36e9f4:	2b00      	cmp	r3, #0
  36e9f6:	d01f      	beq.n	36ea38 <_ZN12SoundManager9stopRadioEv+0x54>
  36e9f8:	268c      	movs	r6, #140
  36e9fa:	00b6      	lsls	r6, r6, #2
  36e9fc:	5983      	ldr	r3, [r0, r6]
  36e9fe:	2701      	movs	r7, #1
  36ea00:	423b      	tst	r3, r7
  36ea02:	d11b      	bne.n	36ea3c <_ZN12SoundManager9stopRadioEv+0x58>
  36ea04:	20c8      	movs	r0, #200
  36ea06:	f712 fe5f 	bl	2816c8 <_Znaj>
  36ea0a:	238c      	movs	r3, #140
  36ea0c:	009b      	lsls	r3, r3, #2
  36ea0e:	58ea      	ldr	r2, [r5, r3]
  36ea10:	2301      	movs	r3, #1
  36ea12:	4914      	ldr	r1, [pc, #80]	(36ea64 <_ZN12SoundManager9stopRadioEv+0x80>)
  36ea14:	401a      	ands	r2, r3
  36ea16:	238a      	movs	r3, #138
  36ea18:	009b      	lsls	r3, r3, #2
  36ea1a:	58eb      	ldr	r3, [r5, r3]
  36ea1c:	1861      	adds	r1, r4, r1
  36ea1e:	1c06      	adds	r6, r0, #0
  36ea20:	9300      	str	r3, [sp, #0]
  36ea22:	2301      	movs	r3, #1
  36ea24:	f710 ea5c 	blx	27eee0 <_stack+0x1feee0>
  36ea28:	480f      	ldr	r0, [pc, #60]	(36ea68 <_ZN12SoundManager9stopRadioEv+0x84>)
  36ea2a:	1c31      	adds	r1, r6, #0
  36ea2c:	1820      	adds	r0, r4, r0
  36ea2e:	f004 fef7 	bl	373820 <appDebugLog>
  36ea32:	1c30      	adds	r0, r6, #0
  36ea34:	f712 fcf6 	bl	281424 <_ZdlPv>
  36ea38:	b003      	add	sp, #12
  36ea3a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36ea3c:	238a      	movs	r3, #138
  36ea3e:	009b      	lsls	r3, r3, #2
  36ea40:	58c0      	ldr	r0, [r0, r3]
  36ea42:	f005 fa8f 	bl	373f64 <nativeStopSoundBig>
  36ea46:	59ab      	ldr	r3, [r5, r6]
  36ea48:	4808      	ldr	r0, [pc, #32]	(36ea6c <_ZN12SoundManager9stopRadioEv+0x88>)
  36ea4a:	4909      	ldr	r1, [pc, #36]	(36ea70 <_ZN12SoundManager9stopRadioEv+0x8c>)
  36ea4c:	43bb      	bics	r3, r7
  36ea4e:	51ab      	str	r3, [r5, r6]
  36ea50:	1820      	adds	r0, r4, r0
  36ea52:	1861      	adds	r1, r4, r1
  36ea54:	f004 fee4 	bl	373820 <appDebugLog>
  36ea58:	e7d4      	b.n	36ea04 <_ZN12SoundManager9stopRadioEv+0x20>
  36ea5a:	46c0      	nop			(mov r8, r8)
  36ea5c:	00305198 	.word	0x00305198
  36ea60:	00000a90 	.word	0x00000a90
  36ea64:	fff517f8 	.word	0xfff517f8
  36ea68:	fff43a64 	.word	0xfff43a64
  36ea6c:	fff517cc 	.word	0xfff517cc
  36ea70:	fff517e0 	.word	0xfff517e0
