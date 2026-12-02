/* _ZN14ScriptCommands14ObjectToEscape5setupEv
 * ScriptCommands::ObjectToEscape::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59942
 * Address: 0x002f2fed  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59942
 * Status: analysis listing
 */

002f2fec <_ZN14ScriptCommands14ObjectToEscape5setupEv>:
  2f2fec:	b570      	push	{r4, r5, r6, lr}
  2f2fee:	1c04      	adds	r4, r0, #0
  2f2ff0:	69e1      	ldr	r1, [r4, #28]
  2f2ff2:	6840      	ldr	r0, [r0, #4]
  2f2ff4:	f7f4 ff40 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2ff8:	4e1e      	ldr	r6, [pc, #120]	(2f3074 <_ZN14ScriptCommands14ObjectToEscape5setupEv+0x88>)
  2f2ffa:	7c23      	ldrb	r3, [r4, #16]
  2f2ffc:	1c05      	adds	r5, r0, #0
  2f2ffe:	447e      	add	r6, pc
  2f3000:	2b00      	cmp	r3, #0
  2f3002:	d017      	beq.n	2f3034 <_ZN14ScriptCommands14ObjectToEscape5setupEv+0x48>
  2f3004:	6942      	ldr	r2, [r0, #20]
  2f3006:	2a00      	cmp	r2, #0
  2f3008:	d004      	beq.n	2f3014 <_ZN14ScriptCommands14ObjectToEscape5setupEv+0x28>
  2f300a:	238e      	movs	r3, #142
  2f300c:	005b      	lsls	r3, r3, #1
  2f300e:	58d3      	ldr	r3, [r2, r3]
  2f3010:	07da      	lsls	r2, r3, #31
  2f3012:	d40f      	bmi.n	2f3034 <_ZN14ScriptCommands14ObjectToEscape5setupEv+0x48>
  2f3014:	4b18      	ldr	r3, [pc, #96]	(2f3078 <_ZN14ScriptCommands14ObjectToEscape5setupEv+0x8c>)
  2f3016:	58f2      	ldr	r2, [r6, r3]
  2f3018:	2324      	movs	r3, #36
  2f301a:	5ceb      	ldrb	r3, [r5, r3]
  2f301c:	56d3      	ldrsb	r3, [r2, r3]
  2f301e:	2b08      	cmp	r3, #8
  2f3020:	d00f      	beq.n	2f3042 <_ZN14ScriptCommands14ObjectToEscape5setupEv+0x56>
  2f3022:	1c28      	adds	r0, r5, #0
  2f3024:	2102      	movs	r1, #2
  2f3026:	f7ae fe53 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2f302a:	1c28      	adds	r0, r5, #0
  2f302c:	2101      	movs	r1, #1
  2f302e:	2201      	movs	r2, #1
  2f3030:	f7c3 fc84 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f3034:	f7da fe90 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f3038:	1c29      	adds	r1, r5, #0
  2f303a:	6962      	ldr	r2, [r4, #20]
  2f303c:	f7db fa14 	bl	2ce468 <_ZN12StoryManager15addEscapeTargetEP11LevelObjecti>
  2f3040:	bd70      	pop	{r4, r5, r6, pc}
  2f3042:	1c28      	adds	r0, r5, #0
  2f3044:	2102      	movs	r1, #2
  2f3046:	f7ae fe43 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2f304a:	682a      	ldr	r2, [r5, #0]
  2f304c:	2386      	movs	r3, #134
  2f304e:	005b      	lsls	r3, r3, #1
  2f3050:	58d3      	ldr	r3, [r2, r3]
  2f3052:	1c28      	adds	r0, r5, #0
  2f3054:	4798      	blx	r3
  2f3056:	1e06      	subs	r6, r0, #0
  2f3058:	d0e7      	beq.n	2f302a <_ZN14ScriptCommands14ObjectToEscape5setupEv+0x3e>
  2f305a:	6832      	ldr	r2, [r6, #0]
  2f305c:	239a      	movs	r3, #154
  2f305e:	005b      	lsls	r3, r3, #1
  2f3060:	58d3      	ldr	r3, [r2, r3]
  2f3062:	1c30      	adds	r0, r6, #0
  2f3064:	4798      	blx	r3
  2f3066:	2800      	cmp	r0, #0
  2f3068:	d0df      	beq.n	2f302a <_ZN14ScriptCommands14ObjectToEscape5setupEv+0x3e>
  2f306a:	1c30      	adds	r0, r6, #0
  2f306c:	2102      	movs	r1, #2
  2f306e:	f7ae fe2f 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2f3072:	e7da      	b.n	2f302a <_ZN14ScriptCommands14ObjectToEscape5setupEv+0x3e>
  2f3074:	00380b86 	.word	0x00380b86
  2f3078:	000005a4 	.word	0x000005a4
