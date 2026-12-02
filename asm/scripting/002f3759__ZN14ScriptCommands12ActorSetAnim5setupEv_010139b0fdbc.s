/* _ZN14ScriptCommands12ActorSetAnim5setupEv
 * ScriptCommands::ActorSetAnim::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61529
 * Address: 0x002f3759  Size: 0x5e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61529
 * Status: analysis listing
 */

002f3758 <_ZN14ScriptCommands12ActorSetAnim5setupEv>:
  2f3758:	b530      	push	{r4, r5, lr}
  2f375a:	1c04      	adds	r4, r0, #0
  2f375c:	b085      	sub	sp, #20
  2f375e:	6a21      	ldr	r1, [r4, #32]
  2f3760:	6840      	ldr	r0, [r0, #4]
  2f3762:	f7f4 fb89 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3766:	1c05      	adds	r5, r0, #0
  2f3768:	f015 fb0e 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f376c:	f013 faf4 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2f3770:	2800      	cmp	r0, #0
  2f3772:	d110      	bne.n	2f3796 <_ZN14ScriptCommands12ActorSetAnim5setupEv+0x3e>
  2f3774:	6921      	ldr	r1, [r4, #16]
  2f3776:	69a2      	ldr	r2, [r4, #24]
  2f3778:	2407      	movs	r4, #7
  2f377a:	6828      	ldr	r0, [r5, #0]
  2f377c:	9400      	str	r4, [sp, #0]
  2f377e:	247d      	movs	r4, #125
  2f3780:	9401      	str	r4, [sp, #4]
  2f3782:	23c4      	movs	r3, #196
  2f3784:	2400      	movs	r4, #0
  2f3786:	9402      	str	r4, [sp, #8]
  2f3788:	005b      	lsls	r3, r3, #1
  2f378a:	58c4      	ldr	r4, [r0, r3]
  2f378c:	1c28      	adds	r0, r5, #0
  2f378e:	2300      	movs	r3, #0
  2f3790:	47a0      	blx	r4
  2f3792:	b005      	add	sp, #20
  2f3794:	bd30      	pop	{r4, r5, pc}
  2f3796:	f015 faf7 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f379a:	1c29      	adds	r1, r5, #0
  2f379c:	f013 fb18 	bl	306dd0 <_ZN13ScriptManager21removeRandomAnimationEP9Character>
  2f37a0:	6963      	ldr	r3, [r4, #20]
  2f37a2:	2b00      	cmp	r3, #0
  2f37a4:	d0e6      	beq.n	2f3774 <_ZN14ScriptCommands12ActorSetAnim5setupEv+0x1c>
  2f37a6:	f015 faef 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f37aa:	6922      	ldr	r2, [r4, #16]
  2f37ac:	1c29      	adds	r1, r5, #0
  2f37ae:	2303      	movs	r3, #3
  2f37b0:	f013 fddc 	bl	30736c <_ZN13ScriptManager18addRandomAnimationEP9Characterii>
  2f37b4:	e7de      	b.n	2f3774 <_ZN14ScriptCommands12ActorSetAnim5setupEv+0x1c>
