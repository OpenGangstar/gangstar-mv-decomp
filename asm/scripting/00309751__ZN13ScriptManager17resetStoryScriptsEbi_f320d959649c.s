/* _ZN13ScriptManager17resetStoryScriptsEbi
 * ScriptManager::resetStoryScripts(bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59027
 * Address: 0x00309751  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59027
 * Status: analysis listing
 */

00309750 <_ZN13ScriptManager17resetStoryScriptsEbi>:
  309750:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  309752:	4657      	mov	r7, sl
  309754:	4646      	mov	r6, r8
  309756:	b4c0      	push	{r6, r7}
  309758:	23be      	movs	r3, #190
  30975a:	009b      	lsls	r3, r3, #2
  30975c:	58c7      	ldr	r7, [r0, r3]
  30975e:	1c06      	adds	r6, r0, #0
  309760:	468a      	mov	sl, r1
  309762:	4690      	mov	r8, r2
  309764:	2f00      	cmp	r7, #0
  309766:	dd1e      	ble.n	3097a6 <_ZN13ScriptManager17resetStoryScriptsEbi+0x56>
  309768:	2400      	movs	r4, #0
  30976a:	e002      	b.n	309772 <_ZN13ScriptManager17resetStoryScriptsEbi+0x22>
  30976c:	3401      	adds	r4, #1
  30976e:	42bc      	cmp	r4, r7
  309770:	da19      	bge.n	3097a6 <_ZN13ScriptManager17resetStoryScriptsEbi+0x56>
  309772:	1c30      	adds	r0, r6, #0
  309774:	1c21      	adds	r1, r4, #0
  309776:	2200      	movs	r2, #0
  309778:	f7fd fad4 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  30977c:	1e05      	subs	r5, r0, #0
  30977e:	d0f5      	beq.n	30976c <_ZN13ScriptManager17resetStoryScriptsEbi+0x1c>
  309780:	2101      	movs	r1, #1
  309782:	1c28      	adds	r0, r5, #0
  309784:	4249      	negs	r1, r1
  309786:	f7de f99b 	bl	2e7ac0 <_ZN6Script6rewindEi>
  30978a:	1c28      	adds	r0, r5, #0
  30978c:	f7de fa0e 	bl	2e7bac <_ZN6Script4lockEv>
  309790:	4544      	cmp	r4, r8
  309792:	d1eb      	bne.n	30976c <_ZN13ScriptManager17resetStoryScriptsEbi+0x1c>
  309794:	2201      	movs	r2, #1
  309796:	1c28      	adds	r0, r5, #0
  309798:	2102      	movs	r1, #2
  30979a:	4252      	negs	r2, r2
  30979c:	3401      	adds	r4, #1
  30979e:	f7de f9af 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  3097a2:	42bc      	cmp	r4, r7
  3097a4:	dbe5      	blt.n	309772 <_ZN13ScriptManager17resetStoryScriptsEbi+0x22>
  3097a6:	4653      	mov	r3, sl
  3097a8:	2b00      	cmp	r3, #0
  3097aa:	d103      	bne.n	3097b4 <_ZN13ScriptManager17resetStoryScriptsEbi+0x64>
  3097ac:	f7ff faec 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  3097b0:	f7fd fd54 	bl	30725c <_ZN13ScriptManager18unlockStoryScriptsEv>
  3097b4:	bc0c      	pop	{r2, r3}
  3097b6:	4690      	mov	r8, r2
  3097b8:	469a      	mov	sl, r3
  3097ba:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
