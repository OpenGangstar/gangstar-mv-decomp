/* _ZN26MissionConditionStayWithin4drawEv
 * MissionConditionStayWithin::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52428
 * Address: 0x002e6c35  Size: 0x66
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayWithin
 * Source file candidate: MissionConditionStayWithin.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52428
 * Status: analysis listing
 */

002e6c34 <_ZN26MissionConditionStayWithin4drawEv>:
  2e6c34:	b570      	push	{r4, r5, r6, lr}
  2e6c36:	1c04      	adds	r4, r0, #0
  2e6c38:	6840      	ldr	r0, [r0, #4]
  2e6c3a:	f7b6 fe01 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2e6c3e:	2800      	cmp	r0, #0
  2e6c40:	d100      	bne.n	2e6c44 <_ZN26MissionConditionStayWithin4drawEv+0x10>
  2e6c42:	bd70      	pop	{r4, r5, r6, pc}
  2e6c44:	6866      	ldr	r6, [r4, #4]
  2e6c46:	2586      	movs	r5, #134
  2e6c48:	006d      	lsls	r5, r5, #1
  2e6c4a:	6833      	ldr	r3, [r6, #0]
  2e6c4c:	1c30      	adds	r0, r6, #0
  2e6c4e:	595b      	ldr	r3, [r3, r5]
  2e6c50:	4798      	blx	r3
  2e6c52:	2800      	cmp	r0, #0
  2e6c54:	d014      	beq.n	2e6c80 <_ZN26MissionConditionStayWithin4drawEv+0x4c>
  2e6c56:	6860      	ldr	r0, [r4, #4]
  2e6c58:	6942      	ldr	r2, [r0, #20]
  2e6c5a:	2a00      	cmp	r2, #0
  2e6c5c:	d0f1      	beq.n	2e6c42 <_ZN26MissionConditionStayWithin4drawEv+0xe>
  2e6c5e:	238e      	movs	r3, #142
  2e6c60:	005b      	lsls	r3, r3, #1
  2e6c62:	58d3      	ldr	r3, [r2, r3]
  2e6c64:	07da      	lsls	r2, r3, #31
  2e6c66:	d5ec      	bpl.n	2e6c42 <_ZN26MissionConditionStayWithin4drawEv+0xe>
  2e6c68:	2101      	movs	r1, #1
  2e6c6a:	4249      	negs	r1, r1
  2e6c6c:	f7bb f830 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e6c70:	6833      	ldr	r3, [r6, #0]
  2e6c72:	1c30      	adds	r0, r6, #0
  2e6c74:	595b      	ldr	r3, [r3, r5]
  2e6c76:	4798      	blx	r3
  2e6c78:	2101      	movs	r1, #1
  2e6c7a:	f7bb f829 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e6c7e:	e7e0      	b.n	2e6c42 <_ZN26MissionConditionStayWithin4drawEv+0xe>
  2e6c80:	6860      	ldr	r0, [r4, #4]
  2e6c82:	6942      	ldr	r2, [r0, #20]
  2e6c84:	2a00      	cmp	r2, #0
  2e6c86:	d004      	beq.n	2e6c92 <_ZN26MissionConditionStayWithin4drawEv+0x5e>
  2e6c88:	238e      	movs	r3, #142
  2e6c8a:	005b      	lsls	r3, r3, #1
  2e6c8c:	58d3      	ldr	r3, [r2, r3]
  2e6c8e:	07da      	lsls	r2, r3, #31
  2e6c90:	d4d7      	bmi.n	2e6c42 <_ZN26MissionConditionStayWithin4drawEv+0xe>
  2e6c92:	2101      	movs	r1, #1
  2e6c94:	f7bb f81c 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e6c98:	e7d3      	b.n	2e6c42 <_ZN26MissionConditionStayWithin4drawEv+0xe>
