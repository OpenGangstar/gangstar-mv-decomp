/* _ZN14ScriptCommands19StoryWaitCheckpoint5setupEv
 * ScriptCommands::StoryWaitCheckpoint::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47734
 * Address: 0x002f1b55  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47734
 * Status: analysis listing
 */

002f1b54 <_ZN14ScriptCommands19StoryWaitCheckpoint5setupEv>:
  2f1b54:	b570      	push	{r4, r5, r6, lr}
  2f1b56:	6845      	ldr	r5, [r0, #4]
  2f1b58:	1c04      	adds	r4, r0, #0
  2f1b5a:	6941      	ldr	r1, [r0, #20]
  2f1b5c:	1c28      	adds	r0, r5, #0
  2f1b5e:	f7f6 f98b 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1b62:	6168      	str	r0, [r5, #20]
  2f1b64:	6863      	ldr	r3, [r4, #4]
  2f1b66:	6958      	ldr	r0, [r3, #20]
  2f1b68:	23a8      	movs	r3, #168
  2f1b6a:	6802      	ldr	r2, [r0, #0]
  2f1b6c:	58d3      	ldr	r3, [r2, r3]
  2f1b6e:	4798      	blx	r3
  2f1b70:	69a3      	ldr	r3, [r4, #24]
  2f1b72:	2b00      	cmp	r3, #0
  2f1b74:	db02      	blt.n	2f1b7c <_ZN14ScriptCommands19StoryWaitCheckpoint5setupEv+0x28>
  2f1b76:	6862      	ldr	r2, [r4, #4]
  2f1b78:	6952      	ldr	r2, [r2, #20]
  2f1b7a:	64d3      	str	r3, [r2, #76]
  2f1b7c:	bd70      	pop	{r4, r5, r6, pc}
