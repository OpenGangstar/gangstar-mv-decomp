/* _ZN14ScriptCommands12RaceAddRival5setupEv
 * ScriptCommands::RaceAddRival::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46684
 * Address: 0x002f2009  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46684
 * Status: analysis listing
 */

002f2008 <_ZN14ScriptCommands12RaceAddRival5setupEv>:
  2f2008:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2f200a:	1c04      	adds	r4, r0, #0
  2f200c:	69e1      	ldr	r1, [r4, #28]
  2f200e:	6840      	ldr	r0, [r0, #4]
  2f2010:	f7f5 ff32 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2014:	6961      	ldr	r1, [r4, #20]
  2f2016:	1c07      	adds	r7, r0, #0
  2f2018:	6860      	ldr	r0, [r4, #4]
  2f201a:	f7f5 ff2d 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f201e:	23a0      	movs	r3, #160
  2f2020:	009b      	lsls	r3, r3, #2
  2f2022:	4d0e      	ldr	r5, [pc, #56]	(2f205c <_ZN14ScriptCommands12RaceAddRival5setupEv+0x54>)
  2f2024:	58c6      	ldr	r6, [r0, r3]
  2f2026:	1c01      	adds	r1, r0, #0
  2f2028:	447d      	add	r5, pc
  2f202a:	2e00      	cmp	r6, #0
  2f202c:	d00c      	beq.n	2f2048 <_ZN14ScriptCommands12RaceAddRival5setupEv+0x40>
  2f202e:	f7db fe93 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f2032:	6885      	ldr	r5, [r0, #8]
  2f2034:	6a20      	ldr	r0, [r4, #32]
  2f2036:	f78c eeac 	blx	27ed90 <_stack+0x1fed90>
  2f203a:	1c31      	adds	r1, r6, #0
  2f203c:	1c03      	adds	r3, r0, #0
  2f203e:	1c3a      	adds	r2, r7, #0
  2f2040:	1c28      	adds	r0, r5, #0
  2f2042:	f7f5 f915 	bl	2e7270 <_ZN4Race11addOpponentEP9CharacterPK4Pathf>
  2f2046:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2f2048:	4b05      	ldr	r3, [pc, #20]	(2f2060 <_ZN14ScriptCommands12RaceAddRival5setupEv+0x58>)
  2f204a:	2201      	movs	r2, #1
  2f204c:	4252      	negs	r2, r2
  2f204e:	58eb      	ldr	r3, [r5, r3]
  2f2050:	6818      	ldr	r0, [r3, #0]
  2f2052:	f7ad f91b 	bl	29f28c <_ZN17GameObjectManager17spawnNPCInVehicleEP7Vehiclei>
  2f2056:	1c06      	adds	r6, r0, #0
  2f2058:	e7e9      	b.n	2f202e <_ZN14ScriptCommands12RaceAddRival5setupEv+0x26>
  2f205a:	46c0      	nop			(mov r8, r8)
  2f205c:	00381b5c 	.word	0x00381b5c
  2f2060:	000021ac 	.word	0x000021ac
