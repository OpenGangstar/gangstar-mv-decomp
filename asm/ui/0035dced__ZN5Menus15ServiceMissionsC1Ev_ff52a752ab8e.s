/* _ZN5Menus15ServiceMissionsC1Ev
 * Menus::ServiceMissions::ServiceMissions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70710
 * Address: 0x0035dced  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70710
 * Status: analysis listing
 */

0035dcec <_ZN5Menus15ServiceMissionsC1Ev>:
  35dcec:	b530      	push	{r4, r5, lr}
  35dcee:	4d12      	ldr	r5, [pc, #72]	(35dd38 <_ZN5Menus15ServiceMissionsC1Ev+0x4c>)
  35dcf0:	4912      	ldr	r1, [pc, #72]	(35dd3c <_ZN5Menus15ServiceMissionsC1Ev+0x50>)
  35dcf2:	b085      	sub	sp, #20
  35dcf4:	447d      	add	r5, pc
  35dcf6:	1869      	adds	r1, r5, r1
  35dcf8:	1c04      	adds	r4, r0, #0
  35dcfa:	f7ff fe37 	bl	35d96c <_ZN5Menus8ServicesC2EPKc>
  35dcfe:	4b10      	ldr	r3, [pc, #64]	(35dd40 <_ZN5Menus15ServiceMissionsC1Ev+0x54>)
  35dd00:	2270      	movs	r2, #112
  35dd02:	a901      	add	r1, sp, #4
  35dd04:	58eb      	ldr	r3, [r5, r3]
  35dd06:	1c20      	adds	r0, r4, #0
  35dd08:	305c      	adds	r0, #92
  35dd0a:	3308      	adds	r3, #8
  35dd0c:	6023      	str	r3, [r4, #0]
  35dd0e:	2300      	movs	r3, #0
  35dd10:	54a3      	strb	r3, [r4, r2]
  35dd12:	2271      	movs	r2, #113
  35dd14:	54a3      	strb	r3, [r4, r2]
  35dd16:	2272      	movs	r2, #114
  35dd18:	54a3      	strb	r3, [r4, r2]
  35dd1a:	2273      	movs	r2, #115
  35dd1c:	54a3      	strb	r3, [r4, r2]
  35dd1e:	2306      	movs	r3, #6
  35dd20:	9301      	str	r3, [sp, #4]
  35dd22:	2312      	movs	r3, #18
  35dd24:	604b      	str	r3, [r1, #4]
  35dd26:	230f      	movs	r3, #15
  35dd28:	608b      	str	r3, [r1, #8]
  35dd2a:	2203      	movs	r2, #3
  35dd2c:	f7fe ffee 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35dd30:	b005      	add	sp, #20
  35dd32:	1c20      	adds	r0, r4, #0
  35dd34:	bd30      	pop	{r4, r5, pc}
  35dd36:	46c0      	nop			(mov r8, r8)
  35dd38:	00315e90 	.word	0x00315e90
  35dd3c:	fff4fdac 	.word	0xfff4fdac
  35dd40:	00002bd0 	.word	0x00002bd0
