/* _ZN14ScriptCommands14ActorDriveWell5setupEv
 * ScriptCommands::ActorDriveWell::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71394
 * Address: 0x002fc745  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71394
 * Status: analysis listing
 */

002fc744 <_ZN14ScriptCommands14ActorDriveWell5setupEv>:
  2fc744:	b570      	push	{r4, r5, r6, lr}
  2fc746:	4c11      	ldr	r4, [pc, #68]	(2fc78c <_ZN14ScriptCommands14ActorDriveWell5setupEv+0x48>)
  2fc748:	4b11      	ldr	r3, [pc, #68]	(2fc790 <_ZN14ScriptCommands14ActorDriveWell5setupEv+0x4c>)
  2fc74a:	447c      	add	r4, pc
  2fc74c:	58e5      	ldr	r5, [r4, r3]
  2fc74e:	6828      	ldr	r0, [r5, #0]
  2fc750:	6803      	ldr	r3, [r0, #0]
  2fc752:	6c5b      	ldr	r3, [r3, #68]
  2fc754:	4798      	blx	r3
  2fc756:	2800      	cmp	r0, #0
  2fc758:	d016      	beq.n	2fc788 <_ZN14ScriptCommands14ActorDriveWell5setupEv+0x44>
  2fc75a:	f7d1 fafd 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fc75e:	6846      	ldr	r6, [r0, #4]
  2fc760:	6828      	ldr	r0, [r5, #0]
  2fc762:	6803      	ldr	r3, [r0, #0]
  2fc764:	6c5b      	ldr	r3, [r3, #68]
  2fc766:	4798      	blx	r3
  2fc768:	490a      	ldr	r1, [pc, #40]	(2fc794 <_ZN14ScriptCommands14ActorDriveWell5setupEv+0x50>)
  2fc76a:	1c05      	adds	r5, r0, #0
  2fc76c:	4a0a      	ldr	r2, [pc, #40]	(2fc798 <_ZN14ScriptCommands14ActorDriveWell5setupEv+0x54>)
  2fc76e:	1861      	adds	r1, r4, r1
  2fc770:	2301      	movs	r3, #1
  2fc772:	2024      	movs	r0, #36
  2fc774:	f784 fed4 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc778:	1c29      	adds	r1, r5, #0
  2fc77a:	1c04      	adds	r4, r0, #0
  2fc77c:	f7e9 fa8c 	bl	2e5c98 <_ZN25MissionConditionDriveWellC1EP7Vehicle>
  2fc780:	1c30      	adds	r0, r6, #0
  2fc782:	1c21      	adds	r1, r4, #0
  2fc784:	f7e8 fa98 	bl	2e4cb8 <_ZN7Mission17registerConditionEP17IMissionCondition>
  2fc788:	bd70      	pop	{r4, r5, r6, pc}
  2fc78a:	46c0      	nop			(mov r8, r8)
  2fc78c:	0037743a 	.word	0x0037743a
  2fc790:	00002844 	.word	0x00002844
  2fc794:	fff48c28 	.word	0xfff48c28
  2fc798:	000003cb 	.word	0x000003cb
