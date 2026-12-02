/* _ZN14ScriptCommands10ActorDrive5setupEv
 * ScriptCommands::ActorDrive::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52922
 * Address: 0x002f4531  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52922
 * Status: analysis listing
 */

002f4530 <_ZN14ScriptCommands10ActorDrive5setupEv>:
  2f4530:	b500      	push	{lr}
  2f4532:	1c03      	adds	r3, r0, #0
  2f4534:	b085      	sub	sp, #20
  2f4536:	6959      	ldr	r1, [r3, #20]
  2f4538:	6840      	ldr	r0, [r0, #4]
  2f453a:	f7f3 fc9d 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f453e:	4b07      	ldr	r3, [pc, #28]	(2f455c <_ZN14ScriptCommands10ActorDrive5setupEv+0x2c>)
  2f4540:	a901      	add	r1, sp, #4
  2f4542:	58c3      	ldr	r3, [r0, r3]
  2f4544:	9301      	str	r3, [sp, #4]
  2f4546:	23a3      	movs	r3, #163
  2f4548:	00db      	lsls	r3, r3, #3
  2f454a:	58c3      	ldr	r3, [r0, r3]
  2f454c:	604b      	str	r3, [r1, #4]
  2f454e:	4b04      	ldr	r3, [pc, #16]	(2f4560 <_ZN14ScriptCommands10ActorDrive5setupEv+0x30>)
  2f4550:	58c3      	ldr	r3, [r0, r3]
  2f4552:	608b      	str	r3, [r1, #8]
  2f4554:	f021 f854 	bl	315600 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE>
  2f4558:	b005      	add	sp, #20
  2f455a:	bd00      	pop	{pc}
  2f455c:	00000514 	.word	0x00000514
  2f4560:	0000051c 	.word	0x0000051c
