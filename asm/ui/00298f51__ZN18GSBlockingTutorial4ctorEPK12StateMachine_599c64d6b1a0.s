/* _ZN18GSBlockingTutorial4ctorEPK12StateMachine
 * GSBlockingTutorial::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56820
 * Address: 0x00298f51  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingTutorial
 * Source file candidate: GSBlockingTutorial.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56820
 * Status: analysis listing
 */

00298f50 <_ZN18GSBlockingTutorial4ctorEPK12StateMachine>:
  298f50:	b570      	push	{r4, r5, r6, lr}
  298f52:	4c1a      	ldr	r4, [pc, #104]	(298fbc <_ZN18GSBlockingTutorial4ctorEPK12StateMachine+0x6c>)
  298f54:	4b1a      	ldr	r3, [pc, #104]	(298fc0 <_ZN18GSBlockingTutorial4ctorEPK12StateMachine+0x70>)
  298f56:	1c05      	adds	r5, r0, #0
  298f58:	447c      	add	r4, pc
  298f5a:	58e3      	ldr	r3, [r4, r3]
  298f5c:	6818      	ldr	r0, [r3, #0]
  298f5e:	f0ce f96d 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  298f62:	f06f ff11 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  298f66:	f06e fa67 	bl	307438 <_ZN13ScriptManager5pauseEv>
  298f6a:	4b16      	ldr	r3, [pc, #88]	(298fc4 <_ZN18GSBlockingTutorial4ctorEPK12StateMachine+0x74>)
  298f6c:	58e3      	ldr	r3, [r4, r3]
  298f6e:	6818      	ldr	r0, [r3, #0]
  298f70:	f01c fbe8 	bl	2b5744 <_ZN11CHudManager4lockEv>
  298f74:	f0bc ffb2 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  298f78:	f0bb fd98 	bl	354aac <_ZNK11MenuManager17hasTutorialActiveEv>
  298f7c:	2800      	cmp	r0, #0
  298f7e:	d003      	beq.n	298f88 <_ZN18GSBlockingTutorial4ctorEPK12StateMachine+0x38>
  298f80:	f0bc ffac 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  298f84:	f0bc fa56 	bl	355434 <_ZN11MenuManager13closeTutorialEv>
  298f88:	f7ec f808 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  298f8c:	f0d5 fba8 	bl	36e6e0 <_ZN12SoundManager13beginCutsceneEv>
  298f90:	f0bc ffa4 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  298f94:	2100      	movs	r1, #0
  298f96:	f0bc fab3 	bl	355500 <_ZN11MenuManager6popAllEb>
  298f9a:	f0bc ff9f 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  298f9e:	f0bb fceb 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  298fa2:	6068      	str	r0, [r5, #4]
  298fa4:	f0bc ff9a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  298fa8:	f0bb fefe 	bl	354da8 <_ZN11MenuManager9hideTextsEv>
  298fac:	f0bc ff96 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  298fb0:	4905      	ldr	r1, [pc, #20]	(298fc8 <_ZN18GSBlockingTutorial4ctorEPK12StateMachine+0x78>)
  298fb2:	2200      	movs	r2, #0
  298fb4:	1861      	adds	r1, r4, r1
  298fb6:	f0bc fa55 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  298fba:	bd70      	pop	{r4, r5, r6, pc}
  298fbc:	003dac2c 	.word	0x003dac2c
  298fc0:	00000554 	.word	0x00000554
  298fc4:	000034a4 	.word	0x000034a4
  298fc8:	fff44bcc 	.word	0xfff44bcc
