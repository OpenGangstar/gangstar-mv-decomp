/* _ZN14ScriptCommands9ActorWalk5setupEv
 * ScriptCommands::ActorWalk::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70598
 * Address: 0x002f1d1d  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70598
 * Status: analysis listing
 */

002f1d1c <_ZN14ScriptCommands9ActorWalk5setupEv>:
  2f1d1c:	b510      	push	{r4, lr}
  2f1d1e:	1c04      	adds	r4, r0, #0
  2f1d20:	b084      	sub	sp, #16
  2f1d22:	6840      	ldr	r0, [r0, #4]
  2f1d24:	69a1      	ldr	r1, [r4, #24]
  2f1d26:	f7f6 f8a7 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1d2a:	7c23      	ldrb	r3, [r4, #16]
  2f1d2c:	2b00      	cmp	r3, #0
  2f1d2e:	d10f      	bne.n	2f1d50 <_ZN14ScriptCommands9ActorWalk5setupEv+0x34>
  2f1d30:	6801      	ldr	r1, [r0, #0]
  2f1d32:	2406      	movs	r4, #6
  2f1d34:	9400      	str	r4, [sp, #0]
  2f1d36:	22c4      	movs	r2, #196
  2f1d38:	247d      	movs	r4, #125
  2f1d3a:	0052      	lsls	r2, r2, #1
  2f1d3c:	9302      	str	r3, [sp, #8]
  2f1d3e:	9401      	str	r4, [sp, #4]
  2f1d40:	588c      	ldr	r4, [r1, r2]
  2f1d42:	22fe      	movs	r2, #254
  2f1d44:	2105      	movs	r1, #5
  2f1d46:	0592      	lsls	r2, r2, #22
  2f1d48:	2300      	movs	r3, #0
  2f1d4a:	47a0      	blx	r4
  2f1d4c:	b004      	add	sp, #16
  2f1d4e:	bd10      	pop	{r4, pc}
  2f1d50:	2106      	movs	r1, #6
  2f1d52:	6802      	ldr	r2, [r0, #0]
  2f1d54:	9100      	str	r1, [sp, #0]
  2f1d56:	217d      	movs	r1, #125
  2f1d58:	9101      	str	r1, [sp, #4]
  2f1d5a:	23c4      	movs	r3, #196
  2f1d5c:	2100      	movs	r1, #0
  2f1d5e:	9102      	str	r1, [sp, #8]
  2f1d60:	005b      	lsls	r3, r3, #1
  2f1d62:	58d4      	ldr	r4, [r2, r3]
  2f1d64:	22fe      	movs	r2, #254
  2f1d66:	21a4      	movs	r1, #164
  2f1d68:	0592      	lsls	r2, r2, #22
  2f1d6a:	2300      	movs	r3, #0
  2f1d6c:	47a0      	blx	r4
  2f1d6e:	e7ed      	b.n	2f1d4c <_ZN14ScriptCommands9ActorWalk5setupEv+0x30>
