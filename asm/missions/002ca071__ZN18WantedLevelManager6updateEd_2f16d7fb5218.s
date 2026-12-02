/* _ZN18WantedLevelManager6updateEd
 * WantedLevelManager::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51421
 * Address: 0x002ca071  Size: 0x14c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51421
 * Status: analysis listing
 */

002ca070 <_ZN18WantedLevelManager6updateEd>:
  2ca070:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ca072:	4657      	mov	r7, sl
  2ca074:	464e      	mov	r6, r9
  2ca076:	4645      	mov	r5, r8
  2ca078:	b4e0      	push	{r5, r6, r7}
  2ca07a:	4d4b      	ldr	r5, [pc, #300]	(2ca1a8 <_ZN18WantedLevelManager6updateEd+0x138>)
  2ca07c:	1c1f      	adds	r7, r3, #0
  2ca07e:	4b4b      	ldr	r3, [pc, #300]	(2ca1ac <_ZN18WantedLevelManager6updateEd+0x13c>)
  2ca080:	447d      	add	r5, pc
  2ca082:	b082      	sub	sp, #8
  2ca084:	58eb      	ldr	r3, [r5, r3]
  2ca086:	1c04      	adds	r4, r0, #0
  2ca088:	1c16      	adds	r6, r2, #0
  2ca08a:	781b      	ldrb	r3, [r3, #0]
  2ca08c:	2b00      	cmp	r3, #0
  2ca08e:	d003      	beq.n	2ca098 <_ZN18WantedLevelManager6updateEd+0x28>
  2ca090:	4b47      	ldr	r3, [pc, #284]	(2ca1b0 <_ZN18WantedLevelManager6updateEd+0x140>)
  2ca092:	58eb      	ldr	r3, [r5, r3]
  2ca094:	681b      	ldr	r3, [r3, #0]
  2ca096:	6043      	str	r3, [r0, #4]
  2ca098:	2363      	movs	r3, #99
  2ca09a:	5ce2      	ldrb	r2, [r4, r3]
  2ca09c:	2a00      	cmp	r2, #0
  2ca09e:	d14a      	bne.n	2ca136 <_ZN18WantedLevelManager6updateEd+0xc6>
  2ca0a0:	6863      	ldr	r3, [r4, #4]
  2ca0a2:	2b00      	cmp	r3, #0
  2ca0a4:	dd2e      	ble.n	2ca104 <_ZN18WantedLevelManager6updateEd+0x94>
  2ca0a6:	2361      	movs	r3, #97
  2ca0a8:	5ce2      	ldrb	r2, [r4, r3]
  2ca0aa:	2a00      	cmp	r2, #0
  2ca0ac:	d053      	beq.n	2ca156 <_ZN18WantedLevelManager6updateEd+0xe6>
  2ca0ae:	4b41      	ldr	r3, [pc, #260]	(2ca1b4 <_ZN18WantedLevelManager6updateEd+0x144>)
  2ca0b0:	21bc      	movs	r1, #188
  2ca0b2:	4688      	mov	r8, r1
  2ca0b4:	58eb      	ldr	r3, [r5, r3]
  2ca0b6:	2170      	movs	r1, #112
  2ca0b8:	4689      	mov	r9, r1
  2ca0ba:	681b      	ldr	r3, [r3, #0]
  2ca0bc:	1c1a      	adds	r2, r3, #0
  2ca0be:	4442      	add	r2, r8
  2ca0c0:	469a      	mov	sl, r3
  2ca0c2:	6813      	ldr	r3, [r2, #0]
  2ca0c4:	2201      	movs	r2, #1
  2ca0c6:	545a      	strb	r2, [r3, r1]
  2ca0c8:	6da2      	ldr	r2, [r4, #88]
  2ca0ca:	6de3      	ldr	r3, [r4, #92]
  2ca0cc:	9200      	str	r2, [sp, #0]
  2ca0ce:	9301      	str	r3, [sp, #4]
  2ca0d0:	9800      	ldr	r0, [sp, #0]
  2ca0d2:	9901      	ldr	r1, [sp, #4]
  2ca0d4:	6863      	ldr	r3, [r4, #4]
  2ca0d6:	3304      	adds	r3, #4
  2ca0d8:	00db      	lsls	r3, r3, #3
  2ca0da:	18e3      	adds	r3, r4, r3
  2ca0dc:	681a      	ldr	r2, [r3, #0]
  2ca0de:	685b      	ldr	r3, [r3, #4]
  2ca0e0:	f7b4 ebf2 	blx	27e8c8 <_stack+0x1fe8c8>
  2ca0e4:	2800      	cmp	r0, #0
  2ca0e6:	d148      	bne.n	2ca17a <_ZN18WantedLevelManager6updateEd+0x10a>
  2ca0e8:	9800      	ldr	r0, [sp, #0]
  2ca0ea:	9901      	ldr	r1, [sp, #4]
  2ca0ec:	1c32      	adds	r2, r6, #0
  2ca0ee:	1c3b      	adds	r3, r7, #0
  2ca0f0:	f7b4 ef38 	blx	27ef64 <_stack+0x1fef64>
  2ca0f4:	65a0      	str	r0, [r4, #88]
  2ca0f6:	65e1      	str	r1, [r4, #92]
  2ca0f8:	b002      	add	sp, #8
  2ca0fa:	bc1c      	pop	{r2, r3, r4}
  2ca0fc:	4690      	mov	r8, r2
  2ca0fe:	4699      	mov	r9, r3
  2ca100:	46a2      	mov	sl, r4
  2ca102:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ca104:	2361      	movs	r3, #97
  2ca106:	5ce3      	ldrb	r3, [r4, r3]
  2ca108:	2b00      	cmp	r3, #0
  2ca10a:	d1d0      	bne.n	2ca0ae <_ZN18WantedLevelManager6updateEd+0x3e>
  2ca10c:	6d21      	ldr	r1, [r4, #80]
  2ca10e:	6d62      	ldr	r2, [r4, #84]
  2ca110:	9100      	str	r1, [sp, #0]
  2ca112:	9201      	str	r2, [sp, #4]
  2ca114:	1c08      	adds	r0, r1, #0
  2ca116:	1c11      	adds	r1, r2, #0
  2ca118:	6a22      	ldr	r2, [r4, #32]
  2ca11a:	6a63      	ldr	r3, [r4, #36]
  2ca11c:	f7b4 ebd4 	blx	27e8c8 <_stack+0x1fe8c8>
  2ca120:	2800      	cmp	r0, #0
  2ca122:	d122      	bne.n	2ca16a <_ZN18WantedLevelManager6updateEd+0xfa>
  2ca124:	1c30      	adds	r0, r6, #0
  2ca126:	1c39      	adds	r1, r7, #0
  2ca128:	9a00      	ldr	r2, [sp, #0]
  2ca12a:	9b01      	ldr	r3, [sp, #4]
  2ca12c:	f7b4 ef1a 	blx	27ef64 <_stack+0x1fef64>
  2ca130:	6520      	str	r0, [r4, #80]
  2ca132:	6561      	str	r1, [r4, #84]
  2ca134:	e7e0      	b.n	2ca0f8 <_ZN18WantedLevelManager6updateEd+0x88>
  2ca136:	4a1f      	ldr	r2, [pc, #124]	(2ca1b4 <_ZN18WantedLevelManager6updateEd+0x144>)
  2ca138:	58aa      	ldr	r2, [r5, r2]
  2ca13a:	6811      	ldr	r1, [r2, #0]
  2ca13c:	22bc      	movs	r2, #188
  2ca13e:	5888      	ldr	r0, [r1, r2]
  2ca140:	2200      	movs	r2, #0
  2ca142:	2170      	movs	r1, #112
  2ca144:	5442      	strb	r2, [r0, r1]
  2ca146:	2161      	movs	r1, #97
  2ca148:	5462      	strb	r2, [r4, r1]
  2ca14a:	54e2      	strb	r2, [r4, r3]
  2ca14c:	4915      	ldr	r1, [pc, #84]	(2ca1a4 <_ZN18WantedLevelManager6updateEd+0x134>)
  2ca14e:	4814      	ldr	r0, [pc, #80]	(2ca1a0 <_ZN18WantedLevelManager6updateEd+0x130>)
  2ca150:	6520      	str	r0, [r4, #80]
  2ca152:	6561      	str	r1, [r4, #84]
  2ca154:	e7d0      	b.n	2ca0f8 <_ZN18WantedLevelManager6updateEd+0x88>
  2ca156:	69e2      	ldr	r2, [r4, #28]
  2ca158:	2a00      	cmp	r2, #0
  2ca15a:	d1d7      	bne.n	2ca10c <_ZN18WantedLevelManager6updateEd+0x9c>
  2ca15c:	2201      	movs	r2, #1
  2ca15e:	54e2      	strb	r2, [r4, r3]
  2ca160:	4b10      	ldr	r3, [pc, #64]	(2ca1a4 <_ZN18WantedLevelManager6updateEd+0x134>)
  2ca162:	4a0f      	ldr	r2, [pc, #60]	(2ca1a0 <_ZN18WantedLevelManager6updateEd+0x130>)
  2ca164:	65a2      	str	r2, [r4, #88]
  2ca166:	65e3      	str	r3, [r4, #92]
  2ca168:	e7c6      	b.n	2ca0f8 <_ZN18WantedLevelManager6updateEd+0x88>
  2ca16a:	2300      	movs	r3, #0
  2ca16c:	60e3      	str	r3, [r4, #12]
  2ca16e:	6063      	str	r3, [r4, #4]
  2ca170:	4b0c      	ldr	r3, [pc, #48]	(2ca1a4 <_ZN18WantedLevelManager6updateEd+0x134>)
  2ca172:	4a0b      	ldr	r2, [pc, #44]	(2ca1a0 <_ZN18WantedLevelManager6updateEd+0x130>)
  2ca174:	6522      	str	r2, [r4, #80]
  2ca176:	6563      	str	r3, [r4, #84]
  2ca178:	e7be      	b.n	2ca0f8 <_ZN18WantedLevelManager6updateEd+0x88>
  2ca17a:	4651      	mov	r1, sl
  2ca17c:	4441      	add	r1, r8
  2ca17e:	680b      	ldr	r3, [r1, #0]
  2ca180:	2600      	movs	r6, #0
  2ca182:	464a      	mov	r2, r9
  2ca184:	549e      	strb	r6, [r3, r2]
  2ca186:	4b0c      	ldr	r3, [pc, #48]	(2ca1b8 <_ZN18WantedLevelManager6updateEd+0x148>)
  2ca188:	60e6      	str	r6, [r4, #12]
  2ca18a:	6066      	str	r6, [r4, #4]
  2ca18c:	58eb      	ldr	r3, [r5, r3]
  2ca18e:	2101      	movs	r1, #1
  2ca190:	6818      	ldr	r0, [r3, #0]
  2ca192:	f003 f99d 	bl	2cd4d0 <_ZN18AchievementManager19recordBadgesEscapedEi>
  2ca196:	2361      	movs	r3, #97
  2ca198:	54e6      	strb	r6, [r4, r3]
  2ca19a:	e7ad      	b.n	2ca0f8 <_ZN18WantedLevelManager6updateEd+0x88>
  2ca19c:	46c0      	nop			(mov r8, r8)
  2ca19e:	46c0      	nop			(mov r8, r8)
  2ca1a0:	00000000 	.word	0x00000000
  2ca1a4:	00000000 	.word	0x00000000
  2ca1a8:	003a9b04 	.word	0x003a9b04
  2ca1ac:	00002858 	.word	0x00002858
  2ca1b0:	00001a84 	.word	0x00001a84
  2ca1b4:	000034a4 	.word	0x000034a4
  2ca1b8:	00000950 	.word	0x00000950
