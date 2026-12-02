/* _ZN14ScriptCommands13ActorDriveBad5setupEv
 * ScriptCommands::ActorDriveBad::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52550
 * Address: 0x002fd72d  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52550
 * Status: analysis listing
 */

002fd72c <_ZN14ScriptCommands13ActorDriveBad5setupEv>:
  2fd72c:	b570      	push	{r4, r5, r6, lr}
  2fd72e:	4a11      	ldr	r2, [pc, #68]	(2fd774 <_ZN14ScriptCommands13ActorDriveBad5setupEv+0x48>)
  2fd730:	2300      	movs	r3, #0
  2fd732:	6103      	str	r3, [r0, #16]
  2fd734:	6183      	str	r3, [r0, #24]
  2fd736:	2300      	movs	r3, #0
  2fd738:	6142      	str	r2, [r0, #20]
  2fd73a:	61c3      	str	r3, [r0, #28]
  2fd73c:	6203      	str	r3, [r0, #32]
  2fd73e:	1c04      	adds	r4, r0, #0
  2fd740:	f78a ff6c 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fd744:	6843      	ldr	r3, [r0, #4]
  2fd746:	4d0c      	ldr	r5, [pc, #48]	(2fd778 <_ZN14ScriptCommands13ActorDriveBad5setupEv+0x4c>)
  2fd748:	62e3      	str	r3, [r4, #44]
  2fd74a:	4b0c      	ldr	r3, [pc, #48]	(2fd77c <_ZN14ScriptCommands13ActorDriveBad5setupEv+0x50>)
  2fd74c:	447d      	add	r5, pc
  2fd74e:	58eb      	ldr	r3, [r5, r3]
  2fd750:	681c      	ldr	r4, [r3, #0]
  2fd752:	1c20      	adds	r0, r4, #0
  2fd754:	f7b8 fae8 	bl	2b5d28 <_ZN11CHudManager23useDriveBadBGInSpyGaugeEv>
  2fd758:	2101      	movs	r1, #1
  2fd75a:	1c20      	adds	r0, r4, #0
  2fd75c:	f7b8 faf0 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2fd760:	f00b fb12 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd764:	1c04      	adds	r4, r0, #0
  2fd766:	f7d0 faf7 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fd76a:	6840      	ldr	r0, [r0, #4]
  2fd76c:	f7e7 fa9a 	bl	2e4ca4 <_ZNK7Mission20getLastObjectiveTextEv>
  2fd770:	6060      	str	r0, [r4, #4]
  2fd772:	bd70      	pop	{r4, r5, r6, pc}
  2fd774:	447a0000 	.word	0x447a0000
  2fd778:	00376438 	.word	0x00376438
  2fd77c:	000034a4 	.word	0x000034a4
