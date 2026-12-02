/* _ZN11CHudManager16displayOnMinimapEP11LevelObjectbb
 * CHudManager::displayOnMinimap(LevelObject*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51140
 * Address: 0x002b693d  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51140
 * Status: analysis listing
 */

002b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>:
  2b693c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b693e:	4b12      	ldr	r3, [pc, #72]	(2b6988 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0x4c>)
  2b6940:	1c17      	adds	r7, r2, #0
  2b6942:	4a12      	ldr	r2, [pc, #72]	(2b698c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0x50>)
  2b6944:	447b      	add	r3, pc
  2b6946:	1c04      	adds	r4, r0, #0
  2b6948:	589b      	ldr	r3, [r3, r2]
  2b694a:	2220      	movs	r2, #32
  2b694c:	1c0e      	adds	r6, r1, #0
  2b694e:	681d      	ldr	r5, [r3, #0]
  2b6950:	8883      	ldrh	r3, [r0, #4]
  2b6952:	4393      	bics	r3, r2
  2b6954:	8083      	strh	r3, [r0, #4]
  2b6956:	239c      	movs	r3, #156
  2b6958:	58e8      	ldr	r0, [r5, r3]
  2b695a:	2800      	cmp	r0, #0
  2b695c:	d002      	beq.n	2b6964 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0x28>
  2b695e:	1c21      	adds	r1, r4, #0
  2b6960:	f005 f926 	bl	2bbbb0 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  2b6964:	2e00      	cmp	r6, #0
  2b6966:	d00e      	beq.n	2b6986 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0x4a>
  2b6968:	88a3      	ldrh	r3, [r4, #4]
  2b696a:	069a      	lsls	r2, r3, #26
  2b696c:	d40b      	bmi.n	2b6986 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0x4a>
  2b696e:	229c      	movs	r2, #156
  2b6970:	58a8      	ldr	r0, [r5, r2]
  2b6972:	2800      	cmp	r0, #0
  2b6974:	d004      	beq.n	2b6980 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0x44>
  2b6976:	1c21      	adds	r1, r4, #0
  2b6978:	1c3a      	adds	r2, r7, #0
  2b697a:	f005 f9a3 	bl	2bbcc4 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  2b697e:	88a3      	ldrh	r3, [r4, #4]
  2b6980:	2220      	movs	r2, #32
  2b6982:	4313      	orrs	r3, r2
  2b6984:	80a3      	strh	r3, [r4, #4]
  2b6986:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2b6988:	003bd240 	.word	0x003bd240
  2b698c:	000034a4 	.word	0x000034a4
