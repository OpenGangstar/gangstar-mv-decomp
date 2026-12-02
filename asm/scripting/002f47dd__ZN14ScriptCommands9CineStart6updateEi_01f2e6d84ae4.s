/* _ZN14ScriptCommands9CineStart6updateEi
 * ScriptCommands::CineStart::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47674
 * Address: 0x002f47dd  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47674
 * Status: analysis listing
 */

002f47dc <_ZN14ScriptCommands9CineStart6updateEi>:
  2f47dc:	b510      	push	{r4, lr}
  2f47de:	1c04      	adds	r4, r0, #0
  2f47e0:	f7ff f95e 	bl	2f3aa0 <_ZN14ScriptCommands9CineStart17canStartCinematicEv>
  2f47e4:	2300      	movs	r3, #0
  2f47e6:	2800      	cmp	r0, #0
  2f47e8:	d00b      	beq.n	2f4802 <_ZN14ScriptCommands9CineStart6updateEi+0x26>
  2f47ea:	f7ff ffdb 	bl	2f47a4 <_Z23checkVehicleForQuickFixv>
  2f47ee:	f014 facb 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f47f2:	2101      	movs	r1, #1
  2f47f4:	f013 fa34 	bl	307c60 <_ZN13ScriptManager8setStateENS_5StateE>
  2f47f8:	6862      	ldr	r2, [r4, #4]
  2f47fa:	2324      	movs	r3, #36
  2f47fc:	2101      	movs	r1, #1
  2f47fe:	54d1      	strb	r1, [r2, r3]
  2f4800:	2301      	movs	r3, #1
  2f4802:	1c18      	adds	r0, r3, #0
  2f4804:	bd10      	pop	{r4, pc}
