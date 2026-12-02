/* _ZN14ScriptCommands13ActorSetAnim24skipEv
 * ScriptCommands::ActorSetAnim2::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61012
 * Address: 0x002f1e6d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61012
 * Status: analysis listing
 */

002f1e6c <_ZN14ScriptCommands13ActorSetAnim24skipEv>:
  2f1e6c:	b510      	push	{r4, lr}
  2f1e6e:	1c04      	adds	r4, r0, #0
  2f1e70:	b084      	sub	sp, #16
  2f1e72:	69e1      	ldr	r1, [r4, #28]
  2f1e74:	6840      	ldr	r0, [r0, #4]
  2f1e76:	f7f5 ffff 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1e7a:	6961      	ldr	r1, [r4, #20]
  2f1e7c:	2407      	movs	r4, #7
  2f1e7e:	6802      	ldr	r2, [r0, #0]
  2f1e80:	9400      	str	r4, [sp, #0]
  2f1e82:	247d      	movs	r4, #125
  2f1e84:	9401      	str	r4, [sp, #4]
  2f1e86:	23c4      	movs	r3, #196
  2f1e88:	2400      	movs	r4, #0
  2f1e8a:	9402      	str	r4, [sp, #8]
  2f1e8c:	005b      	lsls	r3, r3, #1
  2f1e8e:	58d4      	ldr	r4, [r2, r3]
  2f1e90:	22fe      	movs	r2, #254
  2f1e92:	0592      	lsls	r2, r2, #22
  2f1e94:	2300      	movs	r3, #0
  2f1e96:	47a0      	blx	r4
  2f1e98:	b004      	add	sp, #16
  2f1e9a:	bd10      	pop	{r4, pc}
