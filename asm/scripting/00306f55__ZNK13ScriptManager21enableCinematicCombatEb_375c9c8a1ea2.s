/* _ZNK13ScriptManager21enableCinematicCombatEb
 * ScriptManager::enableCinematicCombat(bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58847
 * Address: 0x00306f55  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58847
 * Status: analysis listing
 */

00306f54 <_ZNK13ScriptManager21enableCinematicCombatEb>:
  306f54:	b570      	push	{r4, r5, r6, lr}
  306f56:	4b0b      	ldr	r3, [pc, #44]	(306f84 <_ZNK13ScriptManager21enableCinematicCombatEb+0x30>)
  306f58:	4a0b      	ldr	r2, [pc, #44]	(306f88 <_ZNK13ScriptManager21enableCinematicCombatEb+0x34>)
  306f5a:	1c0d      	adds	r5, r1, #0
  306f5c:	447b      	add	r3, pc
  306f5e:	589b      	ldr	r3, [r3, r2]
  306f60:	2100      	movs	r1, #0
  306f62:	6818      	ldr	r0, [r3, #0]
  306f64:	f796 fd7c 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  306f68:	1e04      	subs	r4, r0, #0
  306f6a:	d009      	beq.n	306f80 <_ZNK13ScriptManager21enableCinematicCombatEb+0x2c>
  306f6c:	4e07      	ldr	r6, [pc, #28]	(306f8c <_ZNK13ScriptManager21enableCinematicCombatEb+0x38>)
  306f6e:	1c20      	adds	r0, r4, #0
  306f70:	f796 fc66 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  306f74:	2800      	cmp	r0, #0
  306f76:	d000      	beq.n	306f7a <_ZNK13ScriptManager21enableCinematicCombatEb+0x26>
  306f78:	55a5      	strb	r5, [r4, r6]
  306f7a:	68e4      	ldr	r4, [r4, #12]
  306f7c:	2c00      	cmp	r4, #0
  306f7e:	d1f6      	bne.n	306f6e <_ZNK13ScriptManager21enableCinematicCombatEb+0x1a>
  306f80:	bd70      	pop	{r4, r5, r6, pc}
  306f82:	46c0      	nop			(mov r8, r8)
  306f84:	0036cc28 	.word	0x0036cc28
  306f88:	000021ac 	.word	0x000021ac
  306f8c:	0000045e 	.word	0x0000045e
