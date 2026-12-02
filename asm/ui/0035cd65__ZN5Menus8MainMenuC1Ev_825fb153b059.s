/* _ZN5Menus8MainMenuC1Ev
 * Menus::MainMenu::MainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66183
 * Address: 0x0035cd65  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66183
 * Status: analysis listing
 */

0035cd64 <_ZN5Menus8MainMenuC1Ev>:
  35cd64:	b530      	push	{r4, r5, lr}
  35cd66:	4d0e      	ldr	r5, [pc, #56]	(35cda0 <_ZN5Menus8MainMenuC1Ev+0x3c>)
  35cd68:	490e      	ldr	r1, [pc, #56]	(35cda4 <_ZN5Menus8MainMenuC1Ev+0x40>)
  35cd6a:	b083      	sub	sp, #12
  35cd6c:	447d      	add	r5, pc
  35cd6e:	1869      	adds	r1, r5, r1
  35cd70:	1c04      	adds	r4, r0, #0
  35cd72:	f7ff ff4b 	bl	35cc0c <_ZN9MenuStateC2EPKc>
  35cd76:	4b0c      	ldr	r3, [pc, #48]	(35cda8 <_ZN5Menus8MainMenuC1Ev+0x44>)
  35cd78:	2270      	movs	r2, #112
  35cd7a:	1c20      	adds	r0, r4, #0
  35cd7c:	58eb      	ldr	r3, [r5, r3]
  35cd7e:	4669      	mov	r1, sp
  35cd80:	305c      	adds	r0, #92
  35cd82:	3308      	adds	r3, #8
  35cd84:	6023      	str	r3, [r4, #0]
  35cd86:	2300      	movs	r3, #0
  35cd88:	54a3      	strb	r3, [r4, r2]
  35cd8a:	2271      	movs	r2, #113
  35cd8c:	54a3      	strb	r3, [r4, r2]
  35cd8e:	9300      	str	r3, [sp, #0]
  35cd90:	2202      	movs	r2, #2
  35cd92:	2314      	movs	r3, #20
  35cd94:	9301      	str	r3, [sp, #4]
  35cd96:	f7ff ffb9 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35cd9a:	b003      	add	sp, #12
  35cd9c:	1c20      	adds	r0, r4, #0
  35cd9e:	bd30      	pop	{r4, r5, pc}
  35cda0:	00316e18 	.word	0x00316e18
  35cda4:	fff45298 	.word	0xfff45298
  35cda8:	00001c54 	.word	0x00001c54
