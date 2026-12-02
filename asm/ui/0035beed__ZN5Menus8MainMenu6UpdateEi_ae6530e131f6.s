/* _ZN5Menus8MainMenu6UpdateEi
 * Menus::MainMenu::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59545
 * Address: 0x0035beed  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59545
 * Status: analysis listing
 */

0035beec <_ZN5Menus8MainMenu6UpdateEi>:
  35beec:	b570      	push	{r4, r5, r6, lr}
  35beee:	b082      	sub	sp, #8
  35bef0:	1c05      	adds	r5, r0, #0
  35bef2:	f7ff fca9 	bl	35b848 <_ZN9MenuState6UpdateEi>
  35bef6:	2371      	movs	r3, #113
  35bef8:	4c18      	ldr	r4, [pc, #96]	(35bf5c <_ZN5Menus8MainMenu6UpdateEi+0x70>)
  35befa:	5cea      	ldrb	r2, [r5, r3]
  35befc:	447c      	add	r4, pc
  35befe:	2a00      	cmp	r2, #0
  35bf00:	d101      	bne.n	35bf06 <_ZN5Menus8MainMenu6UpdateEi+0x1a>
  35bf02:	b002      	add	sp, #8
  35bf04:	bd70      	pop	{r4, r5, r6, pc}
  35bf06:	2600      	movs	r6, #0
  35bf08:	54ee      	strb	r6, [r5, r3]
  35bf0a:	f7f9 ffe7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35bf0e:	4914      	ldr	r1, [pc, #80]	(35bf60 <_ZN5Menus8MainMenu6UpdateEi+0x74>)
  35bf10:	1861      	adds	r1, r4, r1
  35bf12:	f7f9 fa07 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  35bf16:	f7fc fe17 	bl	358b48 <_ZNK5Menus7Confirm9ConfirmedEv>
  35bf1a:	1e04      	subs	r4, r0, #0
  35bf1c:	d108      	bne.n	35bf30 <_ZN5Menus8MainMenu6UpdateEi+0x44>
  35bf1e:	f729 f83d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35bf22:	215d      	movs	r1, #93
  35bf24:	2200      	movs	r2, #0
  35bf26:	2300      	movs	r3, #0
  35bf28:	9400      	str	r4, [sp, #0]
  35bf2a:	f012 fcff 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35bf2e:	e7e8      	b.n	35bf02 <_ZN5Menus8MainMenu6UpdateEi+0x16>
  35bf30:	2370      	movs	r3, #112
  35bf32:	54ee      	strb	r6, [r5, r3]
  35bf34:	f729 f832 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35bf38:	2160      	movs	r1, #96
  35bf3a:	2200      	movs	r2, #0
  35bf3c:	2300      	movs	r3, #0
  35bf3e:	9600      	str	r6, [sp, #0]
  35bf40:	f012 fcf4 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35bf44:	f7fe fac8 	bl	35a4d8 <_ZN5Menus12loadProgressEv>
  35bf48:	f729 f828 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35bf4c:	f012 fcde 	bl	36e90c <_ZN12SoundManager15stopLowFpsMusicEv>
  35bf50:	f729 f842 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  35bf54:	f732 f98e 	bl	28e274 <_ZN12StateMachine8popStateEv>
  35bf58:	e7d3      	b.n	35bf02 <_ZN5Menus8MainMenu6UpdateEi+0x16>
  35bf5a:	46c0      	nop			(mov r8, r8)
  35bf5c:	00317c88 	.word	0x00317c88
  35bf60:	fff453bc 	.word	0xfff453bc
