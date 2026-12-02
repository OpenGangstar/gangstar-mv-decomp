/* _ZN14ScriptCommands12MissionStart6updateEi
 * ScriptCommands::MissionStart::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56432
 * Address: 0x002f3619  Size: 0x5e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56432
 * Status: analysis listing
 */

002f3618 <_ZN14ScriptCommands12MissionStart6updateEi>:
  2f3618:	b570      	push	{r4, r5, r6, lr}
  2f361a:	1c04      	adds	r4, r0, #0
  2f361c:	f7da fb9c 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f3620:	6840      	ldr	r0, [r0, #4]
  2f3622:	f7f1 fb95 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  2f3626:	2800      	cmp	r0, #0
  2f3628:	d119      	bne.n	2f365e <_ZN14ScriptCommands12MissionStart6updateEi+0x46>
  2f362a:	f7da fb95 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f362e:	6925      	ldr	r5, [r4, #16]
  2f3630:	1c06      	adds	r6, r0, #0
  2f3632:	f015 fba9 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f3636:	f013 fb89 	bl	306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  2f363a:	4242      	negs	r2, r0
  2f363c:	4142      	adcs	r2, r0
  2f363e:	4252      	negs	r2, r2
  2f3640:	1c29      	adds	r1, r5, #0
  2f3642:	2300      	movs	r3, #0
  2f3644:	1c30      	adds	r0, r6, #0
  2f3646:	f7da fcd3 	bl	2cdff0 <_ZN12StoryManager12missionStartEiib>
  2f364a:	f015 fb9d 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f364e:	2201      	movs	r2, #1
  2f3650:	4252      	negs	r2, r2
  2f3652:	6861      	ldr	r1, [r4, #4]
  2f3654:	1c13      	adds	r3, r2, #0
  2f3656:	f014 fa4f 	bl	307af8 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  2f365a:	2000      	movs	r0, #0
  2f365c:	bd70      	pop	{r4, r5, r6, pc}
  2f365e:	2800      	cmp	r0, #0
  2f3660:	dbfb      	blt.n	2f365a <_ZN14ScriptCommands12MissionStart6updateEi+0x42>
  2f3662:	3803      	subs	r0, #3
  2f3664:	2801      	cmp	r0, #1
  2f3666:	d8f8      	bhi.n	2f365a <_ZN14ScriptCommands12MissionStart6updateEi+0x42>
  2f3668:	f015 fb8e 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f366c:	2101      	movs	r1, #1
  2f366e:	f013 fc69 	bl	306f44 <_ZN13ScriptManager16WaitForStreamingEb>
  2f3672:	2001      	movs	r0, #1
  2f3674:	e7f2      	b.n	2f365c <_ZN14ScriptCommands12MissionStart6updateEi+0x44>
