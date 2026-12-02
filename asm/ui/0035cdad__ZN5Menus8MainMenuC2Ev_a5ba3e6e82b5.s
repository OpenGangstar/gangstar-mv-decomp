/* _ZN5Menus8MainMenuC2Ev
 * Menus::MainMenu::MainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60954
 * Address: 0x0035cdad  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60954
 * Status: analysis listing
 */

0035cdac <_ZN5Menus8MainMenuC2Ev>:
  35cdac:	b530      	push	{r4, r5, lr}
  35cdae:	4d0e      	ldr	r5, [pc, #56]	(35cde8 <_ZN5Menus8MainMenuC2Ev+0x3c>)
  35cdb0:	490e      	ldr	r1, [pc, #56]	(35cdec <_ZN5Menus8MainMenuC2Ev+0x40>)
  35cdb2:	b083      	sub	sp, #12
  35cdb4:	447d      	add	r5, pc
  35cdb6:	1869      	adds	r1, r5, r1
  35cdb8:	1c04      	adds	r4, r0, #0
  35cdba:	f7ff ff27 	bl	35cc0c <_ZN9MenuStateC2EPKc>
  35cdbe:	4b0c      	ldr	r3, [pc, #48]	(35cdf0 <_ZN5Menus8MainMenuC2Ev+0x44>)
  35cdc0:	2270      	movs	r2, #112
  35cdc2:	1c20      	adds	r0, r4, #0
  35cdc4:	58eb      	ldr	r3, [r5, r3]
  35cdc6:	4669      	mov	r1, sp
  35cdc8:	305c      	adds	r0, #92
  35cdca:	3308      	adds	r3, #8
  35cdcc:	6023      	str	r3, [r4, #0]
  35cdce:	2300      	movs	r3, #0
  35cdd0:	54a3      	strb	r3, [r4, r2]
  35cdd2:	2271      	movs	r2, #113
  35cdd4:	54a3      	strb	r3, [r4, r2]
  35cdd6:	9300      	str	r3, [sp, #0]
  35cdd8:	2202      	movs	r2, #2
  35cdda:	2314      	movs	r3, #20
  35cddc:	9301      	str	r3, [sp, #4]
  35cdde:	f7ff ff95 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35cde2:	b003      	add	sp, #12
  35cde4:	1c20      	adds	r0, r4, #0
  35cde6:	bd30      	pop	{r4, r5, pc}
  35cde8:	00316dd0 	.word	0x00316dd0
  35cdec:	fff45298 	.word	0xfff45298
  35cdf0:	00001c54 	.word	0x00001c54
