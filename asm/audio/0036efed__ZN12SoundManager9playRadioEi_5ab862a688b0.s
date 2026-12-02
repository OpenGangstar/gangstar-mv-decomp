/* _ZN12SoundManager9playRadioEi
 * SoundManager::playRadio(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70996
 * Address: 0x0036efed  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70996
 * Status: analysis listing
 */

0036efec <_ZN12SoundManager9playRadioEi>:
  36efec:	b5f0      	push	{r4, r5, r6, r7, lr}
  36efee:	4647      	mov	r7, r8
  36eff0:	b480      	push	{r7}
  36eff2:	4c26      	ldr	r4, [pc, #152]	(36f08c <_ZN12SoundManager9playRadioEi+0xa0>)
  36eff4:	4b26      	ldr	r3, [pc, #152]	(36f090 <_ZN12SoundManager9playRadioEi+0xa4>)
  36eff6:	1c05      	adds	r5, r0, #0
  36eff8:	447c      	add	r4, pc
  36effa:	58e3      	ldr	r3, [r4, r3]
  36effc:	1c0e      	adds	r6, r1, #0
  36effe:	781b      	ldrb	r3, [r3, #0]
  36f000:	2b00      	cmp	r3, #0
  36f002:	d026      	beq.n	36f052 <_ZN12SoundManager9playRadioEi+0x66>
  36f004:	278c      	movs	r7, #140
  36f006:	00bf      	lsls	r7, r7, #2
  36f008:	59c3      	ldr	r3, [r0, r7]
  36f00a:	2201      	movs	r2, #1
  36f00c:	4690      	mov	r8, r2
  36f00e:	4213      	tst	r3, r2
  36f010:	d122      	bne.n	36f058 <_ZN12SoundManager9playRadioEi+0x6c>
  36f012:	238f      	movs	r3, #143
  36f014:	009b      	lsls	r3, r3, #2
  36f016:	2200      	movs	r2, #0
  36f018:	4f1e      	ldr	r7, [pc, #120]	(36f094 <_ZN12SoundManager9playRadioEi+0xa8>)
  36f01a:	54ea      	strb	r2, [r5, r3]
  36f01c:	1c73      	adds	r3, r6, #1
  36f01e:	d030      	beq.n	36f082 <_ZN12SoundManager9playRadioEi+0x96>
  36f020:	238b      	movs	r3, #139
  36f022:	009b      	lsls	r3, r3, #2
  36f024:	50ee      	str	r6, [r5, r3]
  36f026:	1c31      	adds	r1, r6, #0
  36f028:	1c28      	adds	r0, r5, #0
  36f02a:	f7ff ff67 	bl	36eefc <_ZN12SoundManager14_getRadioTrackEi>
  36f02e:	238a      	movs	r3, #138
  36f030:	009b      	lsls	r3, r3, #2
  36f032:	50e8      	str	r0, [r5, r3]
  36f034:	4918      	ldr	r1, [pc, #96]	(36f098 <_ZN12SoundManager9playRadioEi+0xac>)
  36f036:	2200      	movs	r2, #0
  36f038:	f004 fecc 	bl	373dd4 <nativePlaySoundBig>
  36f03c:	238c      	movs	r3, #140
  36f03e:	009b      	lsls	r3, r3, #2
  36f040:	58e9      	ldr	r1, [r5, r3]
  36f042:	2201      	movs	r2, #1
  36f044:	19e0      	adds	r0, r4, r7
  36f046:	430a      	orrs	r2, r1
  36f048:	4914      	ldr	r1, [pc, #80]	(36f09c <_ZN12SoundManager9playRadioEi+0xb0>)
  36f04a:	50ea      	str	r2, [r5, r3]
  36f04c:	1861      	adds	r1, r4, r1
  36f04e:	f004 fbe7 	bl	373820 <appDebugLog>
  36f052:	bc04      	pop	{r2}
  36f054:	4690      	mov	r8, r2
  36f056:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36f058:	238a      	movs	r3, #138
  36f05a:	009b      	lsls	r3, r3, #2
  36f05c:	58c0      	ldr	r0, [r0, r3]
  36f05e:	f004 ff81 	bl	373f64 <nativeStopSoundBig>
  36f062:	59eb      	ldr	r3, [r5, r7]
  36f064:	4642      	mov	r2, r8
  36f066:	490e      	ldr	r1, [pc, #56]	(36f0a0 <_ZN12SoundManager9playRadioEi+0xb4>)
  36f068:	4393      	bics	r3, r2
  36f06a:	51eb      	str	r3, [r5, r7]
  36f06c:	4f09      	ldr	r7, [pc, #36]	(36f094 <_ZN12SoundManager9playRadioEi+0xa8>)
  36f06e:	1861      	adds	r1, r4, r1
  36f070:	19e0      	adds	r0, r4, r7
  36f072:	f004 fbd5 	bl	373820 <appDebugLog>
  36f076:	238f      	movs	r3, #143
  36f078:	009b      	lsls	r3, r3, #2
  36f07a:	2200      	movs	r2, #0
  36f07c:	54ea      	strb	r2, [r5, r3]
  36f07e:	1c73      	adds	r3, r6, #1
  36f080:	d1ce      	bne.n	36f020 <_ZN12SoundManager9playRadioEi+0x34>
  36f082:	238b      	movs	r3, #139
  36f084:	009b      	lsls	r3, r3, #2
  36f086:	58ee      	ldr	r6, [r5, r3]
  36f088:	e7cd      	b.n	36f026 <_ZN12SoundManager9playRadioEi+0x3a>
  36f08a:	46c0      	nop			(mov r8, r8)
  36f08c:	00304b8c 	.word	0x00304b8c
  36f090:	00000a90 	.word	0x00000a90
  36f094:	fff517cc 	.word	0xfff517cc
  36f098:	42aa0000 	.word	0x42aa0000
  36f09c:	fff51810 	.word	0xfff51810
  36f0a0:	fff517e0 	.word	0xfff517e0
