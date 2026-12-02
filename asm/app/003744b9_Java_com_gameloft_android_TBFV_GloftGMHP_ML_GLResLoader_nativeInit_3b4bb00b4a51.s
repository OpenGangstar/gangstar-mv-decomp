/* Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit
 * Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53263
 * Address: 0x003744b9  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLResLoader.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53263
 * Status: analysis listing
 */

003744b8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit>:
  3744b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3744ba:	4647      	mov	r7, r8
  3744bc:	b480      	push	{r7}
  3744be:	4c1b      	ldr	r4, [pc, #108]	(37452c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit+0x74>)
  3744c0:	4b1b      	ldr	r3, [pc, #108]	(374530 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit+0x78>)
  3744c2:	4d1c      	ldr	r5, [pc, #112]	(374534 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit+0x7c>)
  3744c4:	447c      	add	r4, pc
  3744c6:	58e6      	ldr	r6, [r4, r3]
  3744c8:	1965      	adds	r5, r4, r5
  3744ca:	27e2      	movs	r7, #226
  3744cc:	6830      	ldr	r0, [r6, #0]
  3744ce:	007f      	lsls	r7, r7, #1
  3744d0:	6803      	ldr	r3, [r0, #0]
  3744d2:	6d5b      	ldr	r3, [r3, #84]
  3744d4:	4798      	blx	r3
  3744d6:	6028      	str	r0, [r5, #0]
  3744d8:	1c01      	adds	r1, r0, #0
  3744da:	6830      	ldr	r0, [r6, #0]
  3744dc:	4a16      	ldr	r2, [pc, #88]	(374538 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit+0x80>)
  3744de:	6803      	ldr	r3, [r0, #0]
  3744e0:	18a2      	adds	r2, r4, r2
  3744e2:	469c      	mov	ip, r3
  3744e4:	4b15      	ldr	r3, [pc, #84]	(37453c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit+0x84>)
  3744e6:	191b      	adds	r3, r3, r4
  3744e8:	4698      	mov	r8, r3
  3744ea:	4663      	mov	r3, ip
  3744ec:	59db      	ldr	r3, [r3, r7]
  3744ee:	469c      	mov	ip, r3
  3744f0:	4643      	mov	r3, r8
  3744f2:	47e0      	blx	ip
  3744f4:	6068      	str	r0, [r5, #4]
  3744f6:	6830      	ldr	r0, [r6, #0]
  3744f8:	682b      	ldr	r3, [r5, #0]
  3744fa:	4a11      	ldr	r2, [pc, #68]	(374540 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit+0x88>)
  3744fc:	6801      	ldr	r1, [r0, #0]
  3744fe:	4698      	mov	r8, r3
  374500:	4b10      	ldr	r3, [pc, #64]	(374544 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit+0x8c>)
  374502:	59c9      	ldr	r1, [r1, r7]
  374504:	18a2      	adds	r2, r4, r2
  374506:	18e3      	adds	r3, r4, r3
  374508:	468c      	mov	ip, r1
  37450a:	4641      	mov	r1, r8
  37450c:	47e0      	blx	ip
  37450e:	60a8      	str	r0, [r5, #8]
  374510:	6830      	ldr	r0, [r6, #0]
  374512:	4a0d      	ldr	r2, [pc, #52]	(374548 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit+0x90>)
  374514:	4b0d      	ldr	r3, [pc, #52]	(37454c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit+0x94>)
  374516:	6806      	ldr	r6, [r0, #0]
  374518:	6829      	ldr	r1, [r5, #0]
  37451a:	18a2      	adds	r2, r4, r2
  37451c:	59f6      	ldr	r6, [r6, r7]
  37451e:	18e3      	adds	r3, r4, r3
  374520:	47b0      	blx	r6
  374522:	60e8      	str	r0, [r5, #12]
  374524:	bc04      	pop	{r2}
  374526:	4690      	mov	r8, r2
  374528:	bdf0      	pop	{r4, r5, r6, r7, pc}
  37452a:	46c0      	nop			(mov r8, r8)
  37452c:	002ff6c0 	.word	0x002ff6c0
  374530:	0000357c 	.word	0x0000357c
  374534:	00437f48 	.word	0x00437f48
  374538:	fff52484 	.word	0xfff52484
  37453c:	fff52494 	.word	0xfff52494
  374540:	fff524ac 	.word	0xfff524ac
  374544:	fff524c0 	.word	0xfff524c0
  374548:	fff524dc 	.word	0xfff524dc
  37454c:	fff523f8 	.word	0xfff523f8
