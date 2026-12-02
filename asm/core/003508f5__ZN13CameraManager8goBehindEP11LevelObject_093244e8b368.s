/* _ZN13CameraManager8goBehindEP11LevelObject
 * CameraManager::goBehind(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54291
 * Address: 0x003508f5  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54291
 * Status: analysis listing
 */

003508f4 <_ZN13CameraManager8goBehindEP11LevelObject>:
  3508f4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3508f6:	465f      	mov	r7, fp
  3508f8:	4656      	mov	r6, sl
  3508fa:	464d      	mov	r5, r9
  3508fc:	4644      	mov	r4, r8
  3508fe:	b4f0      	push	{r4, r5, r6, r7}
  350900:	1c04      	adds	r4, r0, #0
  350902:	68c0      	ldr	r0, [r0, #12]
  350904:	468b      	mov	fp, r1
  350906:	f7ff fb47 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  35090a:	6806      	ldr	r6, [r0, #0]
  35090c:	6845      	ldr	r5, [r0, #4]
  35090e:	6887      	ldr	r7, [r0, #8]
  350910:	68e0      	ldr	r0, [r4, #12]
  350912:	f7ff fb43 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  350916:	6803      	ldr	r3, [r0, #0]
  350918:	4659      	mov	r1, fp
  35091a:	4698      	mov	r8, r3
  35091c:	6843      	ldr	r3, [r0, #4]
  35091e:	6880      	ldr	r0, [r0, #8]
  350920:	469a      	mov	sl, r3
  350922:	4681      	mov	r9, r0
  350924:	68e0      	ldr	r0, [r4, #12]
  350926:	f001 ffdd 	bl	3528e4 <_ZN12FollowCamera8goBehindEP11LevelObject>
  35092a:	68e0      	ldr	r0, [r4, #12]
  35092c:	f7ff fb34 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  350930:	6883      	ldr	r3, [r0, #8]
  350932:	6801      	ldr	r1, [r0, #0]
  350934:	6842      	ldr	r2, [r0, #4]
  350936:	6327      	str	r7, [r4, #48]
  350938:	64a7      	str	r7, [r4, #72]
  35093a:	4f1a      	ldr	r7, [pc, #104]	(3509a4 <_ZN13CameraManager8goBehindEP11LevelObject+0xb0>)
  35093c:	62a6      	str	r6, [r4, #40]
  35093e:	62e5      	str	r5, [r4, #44]
  350940:	6426      	str	r6, [r4, #64]
  350942:	6465      	str	r5, [r4, #68]
  350944:	2600      	movs	r6, #0
  350946:	2501      	movs	r5, #1
  350948:	63e3      	str	r3, [r4, #60]
  35094a:	2354      	movs	r3, #84
  35094c:	54e5      	strb	r5, [r4, r3]
  35094e:	6361      	str	r1, [r4, #52]
  350950:	63a2      	str	r2, [r4, #56]
  350952:	64e6      	str	r6, [r4, #76]
  350954:	6525      	str	r5, [r4, #80]
  350956:	65a7      	str	r7, [r4, #88]
  350958:	68e0      	ldr	r0, [r4, #12]
  35095a:	f7ff fb1f 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  35095e:	6883      	ldr	r3, [r0, #8]
  350960:	6801      	ldr	r1, [r0, #0]
  350962:	6842      	ldr	r2, [r0, #4]
  350964:	4640      	mov	r0, r8
  350966:	65e0      	str	r0, [r4, #92]
  350968:	6723      	str	r3, [r4, #112]
  35096a:	4650      	mov	r0, sl
  35096c:	2380      	movs	r3, #128
  35096e:	50e6      	str	r6, [r4, r3]
  350970:	6620      	str	r0, [r4, #96]
  350972:	2384      	movs	r3, #132
  350974:	4648      	mov	r0, r9
  350976:	50e5      	str	r5, [r4, r3]
  350978:	6660      	str	r0, [r4, #100]
  35097a:	238c      	movs	r3, #140
  35097c:	4640      	mov	r0, r8
  35097e:	50e7      	str	r7, [r4, r3]
  350980:	6760      	str	r0, [r4, #116]
  350982:	2388      	movs	r3, #136
  350984:	4650      	mov	r0, sl
  350986:	54e5      	strb	r5, [r4, r3]
  350988:	67a0      	str	r0, [r4, #120]
  35098a:	2325      	movs	r3, #37
  35098c:	4648      	mov	r0, r9
  35098e:	54e5      	strb	r5, [r4, r3]
  350990:	67e0      	str	r0, [r4, #124]
  350992:	66a1      	str	r1, [r4, #104]
  350994:	66e2      	str	r2, [r4, #108]
  350996:	bc3c      	pop	{r2, r3, r4, r5}
  350998:	4690      	mov	r8, r2
  35099a:	4699      	mov	r9, r3
  35099c:	46a2      	mov	sl, r4
  35099e:	46ab      	mov	fp, r5
  3509a0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3509a2:	46c0      	nop			(mov r8, r8)
  3509a4:	3e99999a 	.word	0x3e99999a
