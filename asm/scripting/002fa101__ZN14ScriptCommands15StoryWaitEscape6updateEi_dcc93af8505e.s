/* _ZN14ScriptCommands15StoryWaitEscape6updateEi
 * ScriptCommands::StoryWaitEscape::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56769
 * Address: 0x002fa101  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56769
 * Status: analysis listing
 */

002fa100 <_ZN14ScriptCommands15StoryWaitEscape6updateEi>:
  2fa100:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2fa102:	465f      	mov	r7, fp
  2fa104:	4656      	mov	r6, sl
  2fa106:	464d      	mov	r5, r9
  2fa108:	4644      	mov	r4, r8
  2fa10a:	b4f0      	push	{r4, r5, r6, r7}
  2fa10c:	1c07      	adds	r7, r0, #0
  2fa10e:	f7d3 fe23 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fa112:	f7d3 fe2b 	bl	2cdd6c <_ZNK12StoryManager13getEscapeListEv>
  2fa116:	6804      	ldr	r4, [r0, #0]
  2fa118:	f7d3 fe1e 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fa11c:	f7d3 fe26 	bl	2cdd6c <_ZNK12StoryManager13getEscapeListEv>
  2fa120:	6846      	ldr	r6, [r0, #4]
  2fa122:	2201      	movs	r2, #1
  2fa124:	4690      	mov	r8, r2
  2fa126:	42b4      	cmp	r4, r6
  2fa128:	d03a      	beq.n	2fa1a0 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0xa0>
  2fa12a:	2388      	movs	r3, #136
  2fa12c:	228e      	movs	r2, #142
  2fa12e:	4699      	mov	r9, r3
  2fa130:	0053      	lsls	r3, r2, #1
  2fa132:	2201      	movs	r2, #1
  2fa134:	469a      	mov	sl, r3
  2fa136:	4693      	mov	fp, r2
  2fa138:	e004      	b.n	2fa144 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x44>
  2fa13a:	2300      	movs	r3, #0
  2fa13c:	4698      	mov	r8, r3
  2fa13e:	3408      	adds	r4, #8
  2fa140:	42b4      	cmp	r4, r6
  2fa142:	d023      	beq.n	2fa18c <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x8c>
  2fa144:	6825      	ldr	r5, [r4, #0]
  2fa146:	6862      	ldr	r2, [r4, #4]
  2fa148:	1c38      	adds	r0, r7, #0
  2fa14a:	1c29      	adds	r1, r5, #0
  2fa14c:	f7ff ff54 	bl	2f9ff8 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti>
  2fa150:	2800      	cmp	r0, #0
  2fa152:	d0f2      	beq.n	2fa13a <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x3a>
  2fa154:	682b      	ldr	r3, [r5, #0]
  2fa156:	464a      	mov	r2, r9
  2fa158:	1c28      	adds	r0, r5, #0
  2fa15a:	589b      	ldr	r3, [r3, r2]
  2fa15c:	4798      	blx	r3
  2fa15e:	2800      	cmp	r0, #0
  2fa160:	d0ed      	beq.n	2fa13e <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x3e>
  2fa162:	696b      	ldr	r3, [r5, #20]
  2fa164:	2b00      	cmp	r3, #0
  2fa166:	d0ea      	beq.n	2fa13e <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x3e>
  2fa168:	4652      	mov	r2, sl
  2fa16a:	589b      	ldr	r3, [r3, r2]
  2fa16c:	465a      	mov	r2, fp
  2fa16e:	4213      	tst	r3, r2
  2fa170:	d0e5      	beq.n	2fa13e <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x3e>
  2fa172:	2101      	movs	r1, #1
  2fa174:	1c28      	adds	r0, r5, #0
  2fa176:	4249      	negs	r1, r1
  2fa178:	f7a7 fdaa 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2fa17c:	3408      	adds	r4, #8
  2fa17e:	1c28      	adds	r0, r5, #0
  2fa180:	2100      	movs	r1, #0
  2fa182:	2201      	movs	r2, #1
  2fa184:	f7bc fbda 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2fa188:	42b4      	cmp	r4, r6
  2fa18a:	d1db      	bne.n	2fa144 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x44>
  2fa18c:	4643      	mov	r3, r8
  2fa18e:	2b00      	cmp	r3, #0
  2fa190:	d106      	bne.n	2fa1a0 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0xa0>
  2fa192:	4640      	mov	r0, r8
  2fa194:	bc3c      	pop	{r2, r3, r4, r5}
  2fa196:	4690      	mov	r8, r2
  2fa198:	4699      	mov	r9, r3
  2fa19a:	46a2      	mov	sl, r4
  2fa19c:	46ab      	mov	fp, r5
  2fa19e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2fa1a0:	1c38      	adds	r0, r7, #0
  2fa1a2:	f7f8 fb91 	bl	2f28c8 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv>
  2fa1a6:	e7f4      	b.n	2fa192 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x92>
