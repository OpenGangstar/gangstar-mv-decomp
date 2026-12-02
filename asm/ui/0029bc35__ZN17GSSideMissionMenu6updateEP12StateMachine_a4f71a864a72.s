/* _ZN17GSSideMissionMenu6updateEP12StateMachine
 * GSSideMissionMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53477
 * Address: 0x0029bc35  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSideMissionMenu
 * Source file candidate: GSSideMissionMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53477
 * Status: analysis listing
 */

0029bc34 <_ZN17GSSideMissionMenu6updateEP12StateMachine>:
  29bc34:	b530      	push	{r4, r5, lr}
  29bc36:	4c1a      	ldr	r4, [pc, #104]	(29bca0 <_ZN17GSSideMissionMenu6updateEP12StateMachine+0x6c>)
  29bc38:	b083      	sub	sp, #12
  29bc3a:	6905      	ldr	r5, [r0, #16]
  29bc3c:	447c      	add	r4, pc
  29bc3e:	f0ba f94d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29bc42:	f0b8 fe99 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  29bc46:	4285      	cmp	r5, r0
  29bc48:	da01      	bge.n	29bc4e <_ZN17GSSideMissionMenu6updateEP12StateMachine+0x1a>
  29bc4a:	b003      	add	sp, #12
  29bc4c:	bd30      	pop	{r4, r5, pc}
  29bc4e:	f0ba f945 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29bc52:	4914      	ldr	r1, [pc, #80]	(29bca4 <_ZN17GSSideMissionMenu6updateEP12StateMachine+0x70>)
  29bc54:	1861      	adds	r1, r4, r1
  29bc56:	f0b9 fb65 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  29bc5a:	f0bc ff75 	bl	358b48 <_ZNK5Menus7Confirm9ConfirmedEv>
  29bc5e:	1e04      	subs	r4, r0, #0
  29bc60:	d00e      	beq.n	29bc80 <_ZN17GSSideMissionMenu6updateEP12StateMachine+0x4c>
  29bc62:	f7e9 f99b 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29bc66:	2300      	movs	r3, #0
  29bc68:	2160      	movs	r1, #96
  29bc6a:	2200      	movs	r2, #0
  29bc6c:	9300      	str	r3, [sp, #0]
  29bc6e:	f0d2 fe5d 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  29bc72:	f7e9 f9b1 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  29bc76:	f7f2 fafd 	bl	28e274 <_ZN12StateMachine8popStateEv>
  29bc7a:	f048 fafd 	bl	2e4278 <_ZN18SideMissionManager7confirmEv>
  29bc7e:	e7e4      	b.n	29bc4a <_ZN17GSSideMissionMenu6updateEP12StateMachine+0x16>
  29bc80:	f7e9 f98c 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29bc84:	215d      	movs	r1, #93
  29bc86:	2200      	movs	r2, #0
  29bc88:	2300      	movs	r3, #0
  29bc8a:	9400      	str	r4, [sp, #0]
  29bc8c:	f0d2 fe4e 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  29bc90:	2001      	movs	r0, #1
  29bc92:	f048 fcab 	bl	2e45ec <_ZN18SideMissionManager4stopEb>
  29bc96:	f7e9 f99f 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  29bc9a:	f7f2 faeb 	bl	28e274 <_ZN12StateMachine8popStateEv>
  29bc9e:	e7d4      	b.n	29bc4a <_ZN17GSSideMissionMenu6updateEP12StateMachine+0x16>
  29bca0:	003d7f48 	.word	0x003d7f48
  29bca4:	fff453bc 	.word	0xfff453bc
