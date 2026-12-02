/* _ZN14ScriptCommands14ActorSneakFrom5setupEv
 * ScriptCommands::ActorSneakFrom::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51704
 * Address: 0x002fa80d  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51704
 * Status: analysis listing
 */

002fa80c <_ZN14ScriptCommands14ActorSneakFrom5setupEv>:
  2fa80c:	b570      	push	{r4, r5, r6, lr}
  2fa80e:	1c04      	adds	r4, r0, #0
  2fa810:	69a1      	ldr	r1, [r4, #24]
  2fa812:	6840      	ldr	r0, [r0, #4]
  2fa814:	f7ed fb30 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fa818:	4d0b      	ldr	r5, [pc, #44]	(2fa848 <_ZN14ScriptCommands14ActorSneakFrom5setupEv+0x3c>)
  2fa81a:	490c      	ldr	r1, [pc, #48]	(2fa84c <_ZN14ScriptCommands14ActorSneakFrom5setupEv+0x40>)
  2fa81c:	2301      	movs	r3, #1
  2fa81e:	447d      	add	r5, pc
  2fa820:	1c06      	adds	r6, r0, #0
  2fa822:	1869      	adds	r1, r5, r1
  2fa824:	4a0a      	ldr	r2, [pc, #40]	(2fa850 <_ZN14ScriptCommands14ActorSneakFrom5setupEv+0x44>)
  2fa826:	2010      	movs	r0, #16
  2fa828:	f786 fe7a 	bl	281520 <_Z11CustomAllocjPKcii>
  2fa82c:	1c31      	adds	r1, r6, #0
  2fa82e:	1c05      	adds	r5, r0, #0
  2fa830:	7c22      	ldrb	r2, [r4, #16]
  2fa832:	f7eb ff89 	bl	2e6748 <_ZN25MissionConditionSneakFromC1EP9Characterb>
  2fa836:	61e5      	str	r5, [r4, #28]
  2fa838:	f7d3 fa8e 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fa83c:	69e1      	ldr	r1, [r4, #28]
  2fa83e:	6840      	ldr	r0, [r0, #4]
  2fa840:	f7ea fa3a 	bl	2e4cb8 <_ZN7Mission17registerConditionEP17IMissionCondition>
  2fa844:	bd70      	pop	{r4, r5, r6, pc}
  2fa846:	46c0      	nop			(mov r8, r8)
  2fa848:	00379366 	.word	0x00379366
  2fa84c:	fff48c28 	.word	0xfff48c28
  2fa850:	000008f3 	.word	0x000008f3
