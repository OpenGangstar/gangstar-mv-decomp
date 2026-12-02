/* _ZN18GSBlockingTutorial6updateEP12StateMachine
 * GSBlockingTutorial::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66068
 * Address: 0x00298f01  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingTutorial
 * Source file candidate: GSBlockingTutorial.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66068
 * Status: analysis listing
 */

00298f00 <_ZN18GSBlockingTutorial6updateEP12StateMachine>:
  298f00:	b510      	push	{r4, lr}
  298f02:	6844      	ldr	r4, [r0, #4]
  298f04:	f0bc ffea 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  298f08:	f0bb fd36 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  298f0c:	4284      	cmp	r4, r0
  298f0e:	db03      	blt.n	298f18 <_ZN18GSBlockingTutorial6updateEP12StateMachine+0x18>
  298f10:	f7ec f862 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  298f14:	f7f5 f9ae 	bl	28e274 <_ZN12StateMachine8popStateEv>
  298f18:	bd10      	pop	{r4, pc}
