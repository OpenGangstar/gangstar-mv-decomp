/* _ZN15CControlManager5enterEi
 * CControlManager::enter(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67045
 * Address: 0x002c1251  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67045
 * Status: analysis listing
 */

002c1250 <_ZN15CControlManager5enterEi>:
  2c1250:	b570      	push	{r4, r5, r6, lr}
  2c1252:	69c3      	ldr	r3, [r0, #28]
  2c1254:	1c04      	adds	r4, r0, #0
  2c1256:	1c0d      	adds	r5, r1, #0
  2c1258:	2b03      	cmp	r3, #3
  2c125a:	d005      	beq.n	2c1268 <_ZN15CControlManager5enterEi+0x18>
  2c125c:	f047 fd94 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2c1260:	f045 fd7a 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2c1264:	2800      	cmp	r0, #0
  2c1266:	d004      	beq.n	2c1272 <_ZN15CControlManager5enterEi+0x22>
  2c1268:	2301      	movs	r3, #1
  2c126a:	7663      	strb	r3, [r4, #25]
  2c126c:	2304      	movs	r3, #4
  2c126e:	6265      	str	r5, [r4, #36]
  2c1270:	61e3      	str	r3, [r4, #28]
  2c1272:	bd70      	pop	{r4, r5, r6, pc}
