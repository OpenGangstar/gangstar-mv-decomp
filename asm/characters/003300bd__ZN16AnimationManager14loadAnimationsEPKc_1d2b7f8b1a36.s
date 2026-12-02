/* _ZN16AnimationManager14loadAnimationsEPKc
 * AnimationManager::loadAnimations(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59662
 * Address: 0x003300bd  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59662
 * Status: analysis listing
 */

003300bc <_ZN16AnimationManager14loadAnimationsEPKc>:
  3300bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3300be:	4647      	mov	r7, r8
  3300c0:	b480      	push	{r7}
  3300c2:	4e22      	ldr	r6, [pc, #136]	(33014c <_ZN16AnimationManager14loadAnimationsEPKc+0x90>)
  3300c4:	4a22      	ldr	r2, [pc, #136]	(330150 <_ZN16AnimationManager14loadAnimationsEPKc+0x94>)
  3300c6:	b082      	sub	sp, #8
  3300c8:	447e      	add	r6, pc
  3300ca:	58b3      	ldr	r3, [r6, r2]
  3300cc:	4690      	mov	r8, r2
  3300ce:	6818      	ldr	r0, [r3, #0]
  3300d0:	6803      	ldr	r3, [r0, #0]
  3300d2:	69db      	ldr	r3, [r3, #28]
  3300d4:	4798      	blx	r3
  3300d6:	4669      	mov	r1, sp
  3300d8:	9001      	str	r0, [sp, #4]
  3300da:	f798 ffc1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3300de:	9c00      	ldr	r4, [sp, #0]
  3300e0:	491c      	ldr	r1, [pc, #112]	(330154 <_ZN16AnimationManager14loadAnimationsEPKc+0x98>)
  3300e2:	22d8      	movs	r2, #216
  3300e4:	00e0      	lsls	r0, r4, #3
  3300e6:	1b00      	subs	r0, r0, r4
  3300e8:	0080      	lsls	r0, r0, #2
  3300ea:	1871      	adds	r1, r6, r1
  3300ec:	2302      	movs	r3, #2
  3300ee:	f751 fa17 	bl	281520 <_Z11CustomAllocjPKcii>
  3300f2:	2c00      	cmp	r4, #0
  3300f4:	d009      	beq.n	33010a <_ZN16AnimationManager14loadAnimationsEPKc+0x4e>
  3300f6:	4918      	ldr	r1, [pc, #96]	(330158 <_ZN16AnimationManager14loadAnimationsEPKc+0x9c>)
  3300f8:	1c02      	adds	r2, r0, #0
  3300fa:	2300      	movs	r3, #0
  3300fc:	5871      	ldr	r1, [r6, r1]
  3300fe:	3108      	adds	r1, #8
  330100:	3301      	adds	r3, #1
  330102:	6011      	str	r1, [r2, #0]
  330104:	321c      	adds	r2, #28
  330106:	429c      	cmp	r4, r3
  330108:	d1fa      	bne.n	330100 <_ZN16AnimationManager14loadAnimationsEPKc+0x44>
  33010a:	4f14      	ldr	r7, [pc, #80]	(33015c <_ZN16AnimationManager14loadAnimationsEPKc+0xa0>)
  33010c:	59f3      	ldr	r3, [r6, r7]
  33010e:	6018      	str	r0, [r3, #0]
  330110:	9b00      	ldr	r3, [sp, #0]
  330112:	2b00      	cmp	r3, #0
  330114:	dd0e      	ble.n	330134 <_ZN16AnimationManager14loadAnimationsEPKc+0x78>
  330116:	2500      	movs	r5, #0
  330118:	2400      	movs	r4, #0
  33011a:	e001      	b.n	330120 <_ZN16AnimationManager14loadAnimationsEPKc+0x64>
  33011c:	59f3      	ldr	r3, [r6, r7]
  33011e:	6818      	ldr	r0, [r3, #0]
  330120:	1940      	adds	r0, r0, r5
  330122:	6803      	ldr	r3, [r0, #0]
  330124:	9901      	ldr	r1, [sp, #4]
  330126:	3401      	adds	r4, #1
  330128:	685b      	ldr	r3, [r3, #4]
  33012a:	4798      	blx	r3
  33012c:	9b00      	ldr	r3, [sp, #0]
  33012e:	351c      	adds	r5, #28
  330130:	42a3      	cmp	r3, r4
  330132:	dcf3      	bgt.n	33011c <_ZN16AnimationManager14loadAnimationsEPKc+0x60>
  330134:	4642      	mov	r2, r8
  330136:	58b3      	ldr	r3, [r6, r2]
  330138:	a901      	add	r1, sp, #4
  33013a:	6818      	ldr	r0, [r3, #0]
  33013c:	6803      	ldr	r3, [r0, #0]
  33013e:	695b      	ldr	r3, [r3, #20]
  330140:	4798      	blx	r3
  330142:	b002      	add	sp, #8
  330144:	bc04      	pop	{r2}
  330146:	4690      	mov	r8, r2
  330148:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33014a:	46c0      	nop			(mov r8, r8)
  33014c:	00343abc 	.word	0x00343abc
  330150:	00000aac 	.word	0x00000aac
  330154:	fff4a918 	.word	0xfff4a918
  330158:	00001998 	.word	0x00001998
  33015c:	00003358 	.word	0x00003358
