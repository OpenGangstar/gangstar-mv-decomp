/* _ZN14ScriptCommands8ActorRun5setupEv
 * ScriptCommands::ActorRun::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54812
 * Address: 0x002f1d71  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54812
 * Status: analysis listing
 */

002f1d70 <_ZN14ScriptCommands8ActorRun5setupEv>:
  2f1d70:	b510      	push	{r4, lr}
  2f1d72:	1c04      	adds	r4, r0, #0
  2f1d74:	b084      	sub	sp, #16
  2f1d76:	6840      	ldr	r0, [r0, #4]
  2f1d78:	69a1      	ldr	r1, [r4, #24]
  2f1d7a:	f7f6 f87d 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1d7e:	7c23      	ldrb	r3, [r4, #16]
  2f1d80:	2b00      	cmp	r3, #0
  2f1d82:	d10f      	bne.n	2f1da4 <_ZN14ScriptCommands8ActorRun5setupEv+0x34>
  2f1d84:	6801      	ldr	r1, [r0, #0]
  2f1d86:	2406      	movs	r4, #6
  2f1d88:	9400      	str	r4, [sp, #0]
  2f1d8a:	22c4      	movs	r2, #196
  2f1d8c:	247d      	movs	r4, #125
  2f1d8e:	0052      	lsls	r2, r2, #1
  2f1d90:	9302      	str	r3, [sp, #8]
  2f1d92:	9401      	str	r4, [sp, #4]
  2f1d94:	588c      	ldr	r4, [r1, r2]
  2f1d96:	22fe      	movs	r2, #254
  2f1d98:	2103      	movs	r1, #3
  2f1d9a:	0592      	lsls	r2, r2, #22
  2f1d9c:	2300      	movs	r3, #0
  2f1d9e:	47a0      	blx	r4
  2f1da0:	b004      	add	sp, #16
  2f1da2:	bd10      	pop	{r4, pc}
  2f1da4:	2106      	movs	r1, #6
  2f1da6:	6802      	ldr	r2, [r0, #0]
  2f1da8:	9100      	str	r1, [sp, #0]
  2f1daa:	217d      	movs	r1, #125
  2f1dac:	9101      	str	r1, [sp, #4]
  2f1dae:	23c4      	movs	r3, #196
  2f1db0:	2100      	movs	r1, #0
  2f1db2:	9102      	str	r1, [sp, #8]
  2f1db4:	005b      	lsls	r3, r3, #1
  2f1db6:	58d4      	ldr	r4, [r2, r3]
  2f1db8:	22fe      	movs	r2, #254
  2f1dba:	217b      	movs	r1, #123
  2f1dbc:	0592      	lsls	r2, r2, #22
  2f1dbe:	2300      	movs	r3, #0
  2f1dc0:	47a0      	blx	r4
  2f1dc2:	e7ed      	b.n	2f1da0 <_ZN14ScriptCommands8ActorRun5setupEv+0x30>
