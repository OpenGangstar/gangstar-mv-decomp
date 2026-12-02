/* _ZN14ScriptCommands12MissionStart5setupEv
 * ScriptCommands::MissionStart::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58097
 * Address: 0x002fcd79  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58097
 * Status: analysis listing
 */

002fcd78 <_ZN14ScriptCommands12MissionStart5setupEv>:
  2fcd78:	b570      	push	{r4, r5, r6, lr}
  2fcd7a:	b082      	sub	sp, #8
  2fcd7c:	1c06      	adds	r6, r0, #0
  2fcd7e:	4668      	mov	r0, sp
  2fcd80:	f7cf f862 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  2fcd84:	4668      	mov	r0, sp
  2fcd86:	f7ce fadb 	bl	2cb340 <_ZN8SaveGame13MiniSaveEraseEv>
  2fcd8a:	f00b fffd 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fcd8e:	6873      	ldr	r3, [r6, #4]
  2fcd90:	4c16      	ldr	r4, [pc, #88]	(2fcdec <_ZN14ScriptCommands12MissionStart5setupEv+0x74>)
  2fcd92:	6143      	str	r3, [r0, #20]
  2fcd94:	4b16      	ldr	r3, [pc, #88]	(2fcdf0 <_ZN14ScriptCommands12MissionStart5setupEv+0x78>)
  2fcd96:	447c      	add	r4, pc
  2fcd98:	58e3      	ldr	r3, [r4, r3]
  2fcd9a:	6818      	ldr	r0, [r3, #0]
  2fcd9c:	6803      	ldr	r3, [r0, #0]
  2fcd9e:	6c5b      	ldr	r3, [r3, #68]
  2fcda0:	4798      	blx	r3
  2fcda2:	2800      	cmp	r0, #0
  2fcda4:	d00b      	beq.n	2fcdbe <_ZN14ScriptCommands12MissionStart5setupEv+0x46>
  2fcda6:	4b13      	ldr	r3, [pc, #76]	(2fcdf4 <_ZN14ScriptCommands12MissionStart5setupEv+0x7c>)
  2fcda8:	58e3      	ldr	r3, [r4, r3]
  2fcdaa:	681b      	ldr	r3, [r3, #0]
  2fcdac:	6f5a      	ldr	r2, [r3, #116]
  2fcdae:	2360      	movs	r3, #96
  2fcdb0:	5cd3      	ldrb	r3, [r2, r3]
  2fcdb2:	2b00      	cmp	r3, #0
  2fcdb4:	d003      	beq.n	2fcdbe <_ZN14ScriptCommands12MissionStart5setupEv+0x46>
  2fcdb6:	f788 f8f1 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2fcdba:	f071 fe13 	bl	36e9e4 <_ZN12SoundManager9stopRadioEv>
  2fcdbe:	f7f7 fcf1 	bl	2f47a4 <_Z23checkVehicleForQuickFixv>
  2fcdc2:	4b0d      	ldr	r3, [pc, #52]	(2fcdf8 <_ZN14ScriptCommands12MissionStart5setupEv+0x80>)
  2fcdc4:	58e3      	ldr	r3, [r4, r3]
  2fcdc6:	6818      	ldr	r0, [r3, #0]
  2fcdc8:	f02b ff1c 	bl	328c04 <_ZN6Player12switchPlayerEPS_>
  2fcdcc:	f059 f886 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2fcdd0:	f058 fb38 	bl	355444 <_ZN11MenuManager18forceCloseTutorialEv>
  2fcdd4:	f00b ffd8 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fcdd8:	2301      	movs	r3, #1
  2fcdda:	6443      	str	r3, [r0, #68]
  2fcddc:	f791 ff6e 	bl	28ecbc <_ZN9GS3DStuff13streamingInitEv>
  2fcde0:	4668      	mov	r0, sp
  2fcde2:	f7cf f807 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  2fcde6:	b002      	add	sp, #8
  2fcde8:	bd70      	pop	{r4, r5, r6, pc}
  2fcdea:	46c0      	nop			(mov r8, r8)
  2fcdec:	00376dee 	.word	0x00376dee
  2fcdf0:	00002844 	.word	0x00002844
  2fcdf4:	000034a4 	.word	0x000034a4
  2fcdf8:	000032cc 	.word	0x000032cc
