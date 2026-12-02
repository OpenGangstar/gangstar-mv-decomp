/* _ZN20OnFootControlHandlerD1Ev
 * OnFootControlHandler::~OnFootControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59813
 * Address: 0x002c30fd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59813
 * Status: analysis listing
 */

002c30fc <_ZN20OnFootControlHandlerD1Ev>:
  2c30fc:	b570      	push	{r4, r5, r6, lr}
  2c30fe:	4d08      	ldr	r5, [pc, #32]	(2c3120 <_ZN20OnFootControlHandlerD1Ev+0x24>)
  2c3100:	4b08      	ldr	r3, [pc, #32]	(2c3124 <_ZN20OnFootControlHandlerD1Ev+0x28>)
  2c3102:	1c04      	adds	r4, r0, #0
  2c3104:	447d      	add	r5, pc
  2c3106:	58eb      	ldr	r3, [r5, r3]
  2c3108:	3308      	adds	r3, #8
  2c310a:	6003      	str	r3, [r0, #0]
  2c310c:	2300      	movs	r3, #0
  2c310e:	6043      	str	r3, [r0, #4]
  2c3110:	f7ff ffd8 	bl	2c30c4 <_ZN20OnFootControlHandler10deactivateEv>
  2c3114:	4b04      	ldr	r3, [pc, #16]	(2c3128 <_ZN20OnFootControlHandlerD1Ev+0x2c>)
  2c3116:	1c20      	adds	r0, r4, #0
  2c3118:	58eb      	ldr	r3, [r5, r3]
  2c311a:	3308      	adds	r3, #8
  2c311c:	6023      	str	r3, [r4, #0]
  2c311e:	bd70      	pop	{r4, r5, r6, pc}
  2c3120:	003b0a80 	.word	0x003b0a80
  2c3124:	00000990 	.word	0x00000990
  2c3128:	000008ec 	.word	0x000008ec
