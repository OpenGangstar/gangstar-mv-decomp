/* _ZN14ScriptCommands9ItemPlace5setupEv
 * ScriptCommands::ItemPlace::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48299
 * Address: 0x002f3689  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48299
 * Status: analysis listing
 */

002f3688 <_ZN14ScriptCommands9ItemPlace5setupEv>:
  2f3688:	b530      	push	{r4, r5, lr}
  2f368a:	1c04      	adds	r4, r0, #0
  2f368c:	b085      	sub	sp, #20
  2f368e:	69a1      	ldr	r1, [r4, #24]
  2f3690:	6840      	ldr	r0, [r0, #4]
  2f3692:	f7f4 fbf1 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3696:	6803      	ldr	r3, [r0, #0]
  2f3698:	6925      	ldr	r5, [r4, #16]
  2f369a:	ac01      	add	r4, sp, #4
  2f369c:	1c01      	adds	r1, r0, #0
  2f369e:	6ddb      	ldr	r3, [r3, #92]
  2f36a0:	1c20      	adds	r0, r4, #0
  2f36a2:	4798      	blx	r3
  2f36a4:	1c28      	adds	r0, r5, #0
  2f36a6:	1c21      	adds	r1, r4, #0
  2f36a8:	f02f fbc4 	bl	322e34 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE>
  2f36ac:	b005      	add	sp, #20
  2f36ae:	bd30      	pop	{r4, r5, pc}
