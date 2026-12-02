/* _ZN27MissionConditionStayBetweenC1EP11LevelObjectff
 * MissionConditionStayBetween::MissionConditionStayBetween(LevelObject*, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59060
 * Address: 0x002e6b09  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayBetween
 * Source file candidate: MissionConditionStayBetween.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59060
 * Status: analysis listing
 */

002e6b08 <_ZN27MissionConditionStayBetweenC1EP11LevelObjectff>:
  2e6b08:	b570      	push	{r4, r5, r6, lr}
  2e6b0a:	1c04      	adds	r4, r0, #0
  2e6b0c:	6123      	str	r3, [r4, #16]
  2e6b0e:	4d16      	ldr	r5, [pc, #88]	(2e6b68 <_ZN27MissionConditionStayBetweenC1EP11LevelObjectff+0x60>)
  2e6b10:	2301      	movs	r3, #1
  2e6b12:	425b      	negs	r3, r3
  2e6b14:	4815      	ldr	r0, [pc, #84]	(2e6b6c <_ZN27MissionConditionStayBetweenC1EP11LevelObjectff+0x64>)
  2e6b16:	6163      	str	r3, [r4, #20]
  2e6b18:	2300      	movs	r3, #0
  2e6b1a:	447d      	add	r5, pc
  2e6b1c:	7623      	strb	r3, [r4, #24]
  2e6b1e:	4b14      	ldr	r3, [pc, #80]	(2e6b70 <_ZN27MissionConditionStayBetweenC1EP11LevelObjectff+0x68>)
  2e6b20:	5828      	ldr	r0, [r5, r0]
  2e6b22:	60e2      	str	r2, [r4, #12]
  2e6b24:	58eb      	ldr	r3, [r5, r3]
  2e6b26:	1c06      	adds	r6, r0, #0
  2e6b28:	3608      	adds	r6, #8
  2e6b2a:	6026      	str	r6, [r4, #0]
  2e6b2c:	681e      	ldr	r6, [r3, #0]
  2e6b2e:	3028      	adds	r0, #40
  2e6b30:	6060      	str	r0, [r4, #4]
  2e6b32:	60a1      	str	r1, [r4, #8]
  2e6b34:	1c30      	adds	r0, r6, #0
  2e6b36:	f7cf f8f1 	bl	2b5d1c <_ZN11CHudManager18useSpyBGInSpyGaugeEv>
  2e6b3a:	1c30      	adds	r0, r6, #0
  2e6b3c:	2101      	movs	r1, #1
  2e6b3e:	f7cf f8ff 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2e6b42:	4b0c      	ldr	r3, [pc, #48]	(2e6b74 <_ZN27MissionConditionStayBetweenC1EP11LevelObjectff+0x6c>)
  2e6b44:	1d22      	adds	r2, r4, #4
  2e6b46:	2110      	movs	r1, #16
  2e6b48:	58eb      	ldr	r3, [r5, r3]
  2e6b4a:	6818      	ldr	r0, [r3, #0]
  2e6b4c:	f089 ff10 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2e6b50:	68a0      	ldr	r0, [r4, #8]
  2e6b52:	2100      	movs	r1, #0
  2e6b54:	f7bb f8bc 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e6b58:	68a0      	ldr	r0, [r4, #8]
  2e6b5a:	2101      	movs	r1, #1
  2e6b5c:	2201      	movs	r2, #1
  2e6b5e:	f7cf feed 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e6b62:	1c20      	adds	r0, r4, #0
  2e6b64:	bd70      	pop	{r4, r5, r6, pc}
  2e6b66:	46c0      	nop			(mov r8, r8)
  2e6b68:	0038d06a 	.word	0x0038d06a
  2e6b6c:	000016ec 	.word	0x000016ec
  2e6b70:	000034a4 	.word	0x000034a4
  2e6b74:	00000504 	.word	0x00000504
