/* _ZN5Menus15ServiceMissionsC2Ev
 * Menus::ServiceMissions::ServiceMissions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49864
 * Address: 0x0035dd45  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49864
 * Status: analysis listing
 */

0035dd44 <_ZN5Menus15ServiceMissionsC2Ev>:
  35dd44:	b530      	push	{r4, r5, lr}
  35dd46:	4d12      	ldr	r5, [pc, #72]	(35dd90 <_ZN5Menus15ServiceMissionsC2Ev+0x4c>)
  35dd48:	4912      	ldr	r1, [pc, #72]	(35dd94 <_ZN5Menus15ServiceMissionsC2Ev+0x50>)
  35dd4a:	b085      	sub	sp, #20
  35dd4c:	447d      	add	r5, pc
  35dd4e:	1869      	adds	r1, r5, r1
  35dd50:	1c04      	adds	r4, r0, #0
  35dd52:	f7ff fe0b 	bl	35d96c <_ZN5Menus8ServicesC2EPKc>
  35dd56:	4b10      	ldr	r3, [pc, #64]	(35dd98 <_ZN5Menus15ServiceMissionsC2Ev+0x54>)
  35dd58:	2270      	movs	r2, #112
  35dd5a:	a901      	add	r1, sp, #4
  35dd5c:	58eb      	ldr	r3, [r5, r3]
  35dd5e:	1c20      	adds	r0, r4, #0
  35dd60:	305c      	adds	r0, #92
  35dd62:	3308      	adds	r3, #8
  35dd64:	6023      	str	r3, [r4, #0]
  35dd66:	2300      	movs	r3, #0
  35dd68:	54a3      	strb	r3, [r4, r2]
  35dd6a:	2271      	movs	r2, #113
  35dd6c:	54a3      	strb	r3, [r4, r2]
  35dd6e:	2272      	movs	r2, #114
  35dd70:	54a3      	strb	r3, [r4, r2]
  35dd72:	2273      	movs	r2, #115
  35dd74:	54a3      	strb	r3, [r4, r2]
  35dd76:	2306      	movs	r3, #6
  35dd78:	9301      	str	r3, [sp, #4]
  35dd7a:	2312      	movs	r3, #18
  35dd7c:	604b      	str	r3, [r1, #4]
  35dd7e:	230f      	movs	r3, #15
  35dd80:	608b      	str	r3, [r1, #8]
  35dd82:	2203      	movs	r2, #3
  35dd84:	f7fe ffc2 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35dd88:	b005      	add	sp, #20
  35dd8a:	1c20      	adds	r0, r4, #0
  35dd8c:	bd30      	pop	{r4, r5, pc}
  35dd8e:	46c0      	nop			(mov r8, r8)
  35dd90:	00315e38 	.word	0x00315e38
  35dd94:	fff4fdac 	.word	0xfff4fdac
  35dd98:	00002bd0 	.word	0x00002bd0
