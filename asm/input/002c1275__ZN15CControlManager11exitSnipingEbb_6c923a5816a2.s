/* _ZN15CControlManager11exitSnipingEbb
 * CControlManager::exitSniping(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63771
 * Address: 0x002c1275  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63771
 * Status: analysis listing
 */

002c1274 <_ZN15CControlManager11exitSnipingEbb>:
  2c1274:	b570      	push	{r4, r5, r6, lr}
  2c1276:	4d13      	ldr	r5, [pc, #76]	(2c12c4 <_ZN15CControlManager11exitSnipingEbb+0x50>)
  2c1278:	1c04      	adds	r4, r0, #0
  2c127a:	7681      	strb	r1, [r0, #26]
  2c127c:	447d      	add	r5, pc
  2c127e:	2a00      	cmp	r2, #0
  2c1280:	d103      	bne.n	2c128a <_ZN15CControlManager11exitSnipingEbb+0x16>
  2c1282:	2100      	movs	r1, #0
  2c1284:	f7ff ffe4 	bl	2c1250 <_ZN15CControlManager5enterEi>
  2c1288:	bd70      	pop	{r4, r5, r6, pc}
  2c128a:	6800      	ldr	r0, [r0, #0]
  2c128c:	6803      	ldr	r3, [r0, #0]
  2c128e:	6a1b      	ldr	r3, [r3, #32]
  2c1290:	4798      	blx	r3
  2c1292:	6820      	ldr	r0, [r4, #0]
  2c1294:	6803      	ldr	r3, [r0, #0]
  2c1296:	691b      	ldr	r3, [r3, #16]
  2c1298:	4798      	blx	r3
  2c129a:	6860      	ldr	r0, [r4, #4]
  2c129c:	490a      	ldr	r1, [pc, #40]	(2c12c8 <_ZN15CControlManager11exitSnipingEbb+0x54>)
  2c129e:	6020      	str	r0, [r4, #0]
  2c12a0:	6803      	ldr	r3, [r0, #0]
  2c12a2:	68db      	ldr	r3, [r3, #12]
  2c12a4:	4798      	blx	r3
  2c12a6:	6820      	ldr	r0, [r4, #0]
  2c12a8:	6803      	ldr	r3, [r0, #0]
  2c12aa:	69db      	ldr	r3, [r3, #28]
  2c12ac:	4798      	blx	r3
  2c12ae:	2300      	movs	r3, #0
  2c12b0:	6223      	str	r3, [r4, #32]
  2c12b2:	4b06      	ldr	r3, [pc, #24]	(2c12cc <_ZN15CControlManager11exitSnipingEbb+0x58>)
  2c12b4:	2100      	movs	r1, #0
  2c12b6:	58eb      	ldr	r3, [r5, r3]
  2c12b8:	6818      	ldr	r0, [r3, #0]
  2c12ba:	6803      	ldr	r3, [r0, #0]
  2c12bc:	6b5b      	ldr	r3, [r3, #52]
  2c12be:	4798      	blx	r3
  2c12c0:	e7e2      	b.n	2c1288 <_ZN15CControlManager11exitSnipingEbb+0x14>
  2c12c2:	46c0      	nop			(mov r8, r8)
  2c12c4:	003b2908 	.word	0x003b2908
  2c12c8:	3e99999a 	.word	0x3e99999a
  2c12cc:	00002844 	.word	0x00002844
