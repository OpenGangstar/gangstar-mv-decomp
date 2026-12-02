/* _ZN8GSUpsell6updateEP12StateMachine
 * GSUpsell::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55176
 * Address: 0x0029c46d  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSUpsell
 * Source file candidate: GSUpsell.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55176
 * Status: analysis listing
 */

0029c46c <_ZN8GSUpsell6updateEP12StateMachine>:
  29c46c:	b510      	push	{r4, lr}
  29c46e:	6844      	ldr	r4, [r0, #4]
  29c470:	f0b9 fd34 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c474:	f0b8 fa80 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  29c478:	4284      	cmp	r4, r0
  29c47a:	db03      	blt.n	29c484 <_ZN8GSUpsell6updateEP12StateMachine+0x18>
  29c47c:	f7e8 fdac 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  29c480:	f7eb f8e4 	bl	28764c <_ZN12StateMachine11switchStateI10GSMainMenuEEPT_v>
  29c484:	bd10      	pop	{r4, pc}
