/* _ZN5Menus6SplashC1Ev
 * Menus::Splash::Splash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46487
 * Address: 0x0035cdf5  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46487
 * Status: analysis listing
 */

0035cdf4 <_ZN5Menus6SplashC1Ev>:
  35cdf4:	b530      	push	{r4, r5, lr}
  35cdf6:	4c0b      	ldr	r4, [pc, #44]	(35ce24 <_ZN5Menus6SplashC1Ev+0x30>)
  35cdf8:	490b      	ldr	r1, [pc, #44]	(35ce28 <_ZN5Menus6SplashC1Ev+0x34>)
  35cdfa:	b083      	sub	sp, #12
  35cdfc:	447c      	add	r4, pc
  35cdfe:	1861      	adds	r1, r4, r1
  35ce00:	1c05      	adds	r5, r0, #0
  35ce02:	f7ff ff03 	bl	35cc0c <_ZN9MenuStateC2EPKc>
  35ce06:	4b09      	ldr	r3, [pc, #36]	(35ce2c <_ZN5Menus6SplashC1Ev+0x38>)
  35ce08:	1c28      	adds	r0, r5, #0
  35ce0a:	a901      	add	r1, sp, #4
  35ce0c:	58e3      	ldr	r3, [r4, r3]
  35ce0e:	305c      	adds	r0, #92
  35ce10:	2201      	movs	r2, #1
  35ce12:	3308      	adds	r3, #8
  35ce14:	602b      	str	r3, [r5, #0]
  35ce16:	2319      	movs	r3, #25
  35ce18:	9301      	str	r3, [sp, #4]
  35ce1a:	f7ff ff77 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35ce1e:	b003      	add	sp, #12
  35ce20:	1c28      	adds	r0, r5, #0
  35ce22:	bd30      	pop	{r4, r5, pc}
  35ce24:	00316d88 	.word	0x00316d88
  35ce28:	fff4fef0 	.word	0xfff4fef0
  35ce2c:	0000182c 	.word	0x0000182c
