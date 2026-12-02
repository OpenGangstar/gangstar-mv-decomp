/* _ZN27MissionConditionStayBetweenD1Ev
 * MissionConditionStayBetween::~MissionConditionStayBetween()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71900
 * Address: 0x002e6a01  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayBetween
 * Source file candidate: MissionConditionStayBetween.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71900
 * Status: analysis listing
 */

002e6a00 <_ZN27MissionConditionStayBetweenD1Ev>:
  2e6a00:	b570      	push	{r4, r5, r6, lr}
  2e6a02:	4d15      	ldr	r5, [pc, #84]	(2e6a58 <_ZN27MissionConditionStayBetweenD1Ev+0x58>)
  2e6a04:	4b15      	ldr	r3, [pc, #84]	(2e6a5c <_ZN27MissionConditionStayBetweenD1Ev+0x5c>)
  2e6a06:	1c04      	adds	r4, r0, #0
  2e6a08:	447d      	add	r5, pc
  2e6a0a:	58eb      	ldr	r3, [r5, r3]
  2e6a0c:	2100      	movs	r1, #0
  2e6a0e:	1c1a      	adds	r2, r3, #0
  2e6a10:	3328      	adds	r3, #40
  2e6a12:	6043      	str	r3, [r0, #4]
  2e6a14:	4b12      	ldr	r3, [pc, #72]	(2e6a60 <_ZN27MissionConditionStayBetweenD1Ev+0x60>)
  2e6a16:	3208      	adds	r2, #8
  2e6a18:	6002      	str	r2, [r0, #0]
  2e6a1a:	58eb      	ldr	r3, [r5, r3]
  2e6a1c:	6818      	ldr	r0, [r3, #0]
  2e6a1e:	f7cf f98f 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2e6a22:	4b10      	ldr	r3, [pc, #64]	(2e6a64 <_ZN27MissionConditionStayBetweenD1Ev+0x64>)
  2e6a24:	1d22      	adds	r2, r4, #4
  2e6a26:	2110      	movs	r1, #16
  2e6a28:	58eb      	ldr	r3, [r5, r3]
  2e6a2a:	6818      	ldr	r0, [r3, #0]
  2e6a2c:	f089 ff8c 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2e6a30:	68a0      	ldr	r0, [r4, #8]
  2e6a32:	2201      	movs	r2, #1
  2e6a34:	2100      	movs	r1, #0
  2e6a36:	f7cf ff81 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e6a3a:	2101      	movs	r1, #1
  2e6a3c:	68a0      	ldr	r0, [r4, #8]
  2e6a3e:	4249      	negs	r1, r1
  2e6a40:	f7bb f946 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e6a44:	4b08      	ldr	r3, [pc, #32]	(2e6a68 <_ZN27MissionConditionStayBetweenD1Ev+0x68>)
  2e6a46:	1c20      	adds	r0, r4, #0
  2e6a48:	58eb      	ldr	r3, [r5, r3]
  2e6a4a:	3308      	adds	r3, #8
  2e6a4c:	6063      	str	r3, [r4, #4]
  2e6a4e:	4b07      	ldr	r3, [pc, #28]	(2e6a6c <_ZN27MissionConditionStayBetweenD1Ev+0x6c>)
  2e6a50:	58eb      	ldr	r3, [r5, r3]
  2e6a52:	3308      	adds	r3, #8
  2e6a54:	6023      	str	r3, [r4, #0]
  2e6a56:	bd70      	pop	{r4, r5, r6, pc}
  2e6a58:	0038d17c 	.word	0x0038d17c
  2e6a5c:	000016ec 	.word	0x000016ec
  2e6a60:	000034a4 	.word	0x000034a4
  2e6a64:	00000504 	.word	0x00000504
  2e6a68:	000008ec 	.word	0x000008ec
  2e6a6c:	00001f1c 	.word	0x00001f1c
