/* _ZN11LevelObject11GetMetatypeEv
 * LevelObject::GetMetatype()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57648
 * Address: 0x002a1ca1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57648
 * Status: analysis listing
 */

002a1ca0 <_ZN11LevelObject11GetMetatypeEv>:
  2a1ca0:	b570      	push	{r4, r5, r6, lr}
  2a1ca2:	2524      	movs	r5, #36
  2a1ca4:	4b08      	ldr	r3, [pc, #32]	(2a1cc8 <_ZN11LevelObject11GetMetatypeEv+0x28>)
  2a1ca6:	1c04      	adds	r4, r0, #0
  2a1ca8:	5d40      	ldrb	r0, [r0, r5]
  2a1caa:	447b      	add	r3, pc
  2a1cac:	28ff      	cmp	r0, #255
  2a1cae:	d000      	beq.n	2a1cb2 <_ZN11LevelObject11GetMetatypeEv+0x12>
  2a1cb0:	bd70      	pop	{r4, r5, r6, pc}
  2a1cb2:	4a06      	ldr	r2, [pc, #24]	(2a1ccc <_ZN11LevelObject11GetMetatypeEv+0x2c>)
  2a1cb4:	69e1      	ldr	r1, [r4, #28]
  2a1cb6:	589b      	ldr	r3, [r3, r2]
  2a1cb8:	6818      	ldr	r0, [r3, #0]
  2a1cba:	f7fc faef 	bl	29e29c <_ZN17GameObjectManager19GetMetatypeFromNameEPKc>
  2a1cbe:	0600      	lsls	r0, r0, #24
  2a1cc0:	0e00      	lsrs	r0, r0, #24
  2a1cc2:	5560      	strb	r0, [r4, r5]
  2a1cc4:	e7f4      	b.n	2a1cb0 <_ZN11LevelObject11GetMetatypeEv+0x10>
  2a1cc6:	46c0      	nop			(mov r8, r8)
  2a1cc8:	003d1eda 	.word	0x003d1eda
  2a1ccc:	000021ac 	.word	0x000021ac
