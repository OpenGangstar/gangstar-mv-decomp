/* _ZN27MissionConditionStayBetweenD2Ev
 * MissionConditionStayBetween::~MissionConditionStayBetween()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47033
 * Address: 0x002e6a99  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayBetween
 * Source file candidate: MissionConditionStayBetween.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47033
 * Status: analysis listing
 */

002e6a98 <_ZN27MissionConditionStayBetweenD2Ev>:
  2e6a98:	b570      	push	{r4, r5, r6, lr}
  2e6a9a:	4d15      	ldr	r5, [pc, #84]	(2e6af0 <_ZN27MissionConditionStayBetweenD2Ev+0x58>)
  2e6a9c:	4b15      	ldr	r3, [pc, #84]	(2e6af4 <_ZN27MissionConditionStayBetweenD2Ev+0x5c>)
  2e6a9e:	1c04      	adds	r4, r0, #0
  2e6aa0:	447d      	add	r5, pc
  2e6aa2:	58eb      	ldr	r3, [r5, r3]
  2e6aa4:	2100      	movs	r1, #0
  2e6aa6:	1c1a      	adds	r2, r3, #0
  2e6aa8:	3328      	adds	r3, #40
  2e6aaa:	6043      	str	r3, [r0, #4]
  2e6aac:	4b12      	ldr	r3, [pc, #72]	(2e6af8 <_ZN27MissionConditionStayBetweenD2Ev+0x60>)
  2e6aae:	3208      	adds	r2, #8
  2e6ab0:	6002      	str	r2, [r0, #0]
  2e6ab2:	58eb      	ldr	r3, [r5, r3]
  2e6ab4:	6818      	ldr	r0, [r3, #0]
  2e6ab6:	f7cf f943 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2e6aba:	4b10      	ldr	r3, [pc, #64]	(2e6afc <_ZN27MissionConditionStayBetweenD2Ev+0x64>)
  2e6abc:	1d22      	adds	r2, r4, #4
  2e6abe:	2110      	movs	r1, #16
  2e6ac0:	58eb      	ldr	r3, [r5, r3]
  2e6ac2:	6818      	ldr	r0, [r3, #0]
  2e6ac4:	f089 ff40 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2e6ac8:	68a0      	ldr	r0, [r4, #8]
  2e6aca:	2201      	movs	r2, #1
  2e6acc:	2100      	movs	r1, #0
  2e6ace:	f7cf ff35 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e6ad2:	2101      	movs	r1, #1
  2e6ad4:	68a0      	ldr	r0, [r4, #8]
  2e6ad6:	4249      	negs	r1, r1
  2e6ad8:	f7bb f8fa 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e6adc:	4b08      	ldr	r3, [pc, #32]	(2e6b00 <_ZN27MissionConditionStayBetweenD2Ev+0x68>)
  2e6ade:	1c20      	adds	r0, r4, #0
  2e6ae0:	58eb      	ldr	r3, [r5, r3]
  2e6ae2:	3308      	adds	r3, #8
  2e6ae4:	6063      	str	r3, [r4, #4]
  2e6ae6:	4b07      	ldr	r3, [pc, #28]	(2e6b04 <_ZN27MissionConditionStayBetweenD2Ev+0x6c>)
  2e6ae8:	58eb      	ldr	r3, [r5, r3]
  2e6aea:	3308      	adds	r3, #8
  2e6aec:	6023      	str	r3, [r4, #0]
  2e6aee:	bd70      	pop	{r4, r5, r6, pc}
  2e6af0:	0038d0e4 	.word	0x0038d0e4
  2e6af4:	000016ec 	.word	0x000016ec
  2e6af8:	000034a4 	.word	0x000034a4
  2e6afc:	00000504 	.word	0x00000504
  2e6b00:	000008ec 	.word	0x000008ec
  2e6b04:	00001f1c 	.word	0x00001f1c
