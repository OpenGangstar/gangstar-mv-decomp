/* _ZN27MissionConditionStayBetweenC2EP11LevelObjectff
 * MissionConditionStayBetween::MissionConditionStayBetween(LevelObject*, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57822
 * Address: 0x002e6b79  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayBetween
 * Source file candidate: MissionConditionStayBetween.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57822
 * Status: analysis listing
 */

002e6b78 <_ZN27MissionConditionStayBetweenC2EP11LevelObjectff>:
  2e6b78:	b570      	push	{r4, r5, r6, lr}
  2e6b7a:	1c04      	adds	r4, r0, #0
  2e6b7c:	6123      	str	r3, [r4, #16]
  2e6b7e:	4d16      	ldr	r5, [pc, #88]	(2e6bd8 <_ZN27MissionConditionStayBetweenC2EP11LevelObjectff+0x60>)
  2e6b80:	2301      	movs	r3, #1
  2e6b82:	425b      	negs	r3, r3
  2e6b84:	4815      	ldr	r0, [pc, #84]	(2e6bdc <_ZN27MissionConditionStayBetweenC2EP11LevelObjectff+0x64>)
  2e6b86:	6163      	str	r3, [r4, #20]
  2e6b88:	2300      	movs	r3, #0
  2e6b8a:	447d      	add	r5, pc
  2e6b8c:	7623      	strb	r3, [r4, #24]
  2e6b8e:	4b14      	ldr	r3, [pc, #80]	(2e6be0 <_ZN27MissionConditionStayBetweenC2EP11LevelObjectff+0x68>)
  2e6b90:	5828      	ldr	r0, [r5, r0]
  2e6b92:	60e2      	str	r2, [r4, #12]
  2e6b94:	58eb      	ldr	r3, [r5, r3]
  2e6b96:	1c06      	adds	r6, r0, #0
  2e6b98:	3608      	adds	r6, #8
  2e6b9a:	6026      	str	r6, [r4, #0]
  2e6b9c:	681e      	ldr	r6, [r3, #0]
  2e6b9e:	3028      	adds	r0, #40
  2e6ba0:	6060      	str	r0, [r4, #4]
  2e6ba2:	60a1      	str	r1, [r4, #8]
  2e6ba4:	1c30      	adds	r0, r6, #0
  2e6ba6:	f7cf f8b9 	bl	2b5d1c <_ZN11CHudManager18useSpyBGInSpyGaugeEv>
  2e6baa:	1c30      	adds	r0, r6, #0
  2e6bac:	2101      	movs	r1, #1
  2e6bae:	f7cf f8c7 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2e6bb2:	4b0c      	ldr	r3, [pc, #48]	(2e6be4 <_ZN27MissionConditionStayBetweenC2EP11LevelObjectff+0x6c>)
  2e6bb4:	1d22      	adds	r2, r4, #4
  2e6bb6:	2110      	movs	r1, #16
  2e6bb8:	58eb      	ldr	r3, [r5, r3]
  2e6bba:	6818      	ldr	r0, [r3, #0]
  2e6bbc:	f089 fed8 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2e6bc0:	68a0      	ldr	r0, [r4, #8]
  2e6bc2:	2100      	movs	r1, #0
  2e6bc4:	f7bb f884 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e6bc8:	68a0      	ldr	r0, [r4, #8]
  2e6bca:	2101      	movs	r1, #1
  2e6bcc:	2201      	movs	r2, #1
  2e6bce:	f7cf feb5 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e6bd2:	1c20      	adds	r0, r4, #0
  2e6bd4:	bd70      	pop	{r4, r5, r6, pc}
  2e6bd6:	46c0      	nop			(mov r8, r8)
  2e6bd8:	0038cffa 	.word	0x0038cffa
  2e6bdc:	000016ec 	.word	0x000016ec
  2e6be0:	000034a4 	.word	0x000034a4
  2e6be4:	00000504 	.word	0x00000504
