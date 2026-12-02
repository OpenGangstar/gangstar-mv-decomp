/* _ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv
 * ScriptCommands::ActorWaitCurrentAnimAndSet::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64142
 * Address: 0x002f4059  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64142
 * Status: analysis listing
 */

002f4058 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv>:
  2f4058:	b570      	push	{r4, r5, r6, lr}
  2f405a:	6843      	ldr	r3, [r0, #4]
  2f405c:	1c04      	adds	r4, r0, #0
  2f405e:	695d      	ldr	r5, [r3, #20]
  2f4060:	7d03      	ldrb	r3, [r0, #20]
  2f4062:	2b00      	cmp	r3, #0
  2f4064:	d006      	beq.n	2f4074 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0x1c>
  2f4066:	1c28      	adds	r0, r5, #0
  2f4068:	302c      	adds	r0, #44
  2f406a:	f040 fdb3 	bl	334bd4 <_ZNK17CharacterAnimator19isSubAnimationEndedEv>
  2f406e:	2800      	cmp	r0, #0
  2f4070:	d10d      	bne.n	2f408e <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0x36>
  2f4072:	bd70      	pop	{r4, r5, r6, pc}
  2f4074:	1c28      	adds	r0, r5, #0
  2f4076:	302c      	adds	r0, #44
  2f4078:	f040 fda6 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  2f407c:	2800      	cmp	r0, #0
  2f407e:	d0f8      	beq.n	2f4072 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0x1a>
  2f4080:	682b      	ldr	r3, [r5, #0]
  2f4082:	6921      	ldr	r1, [r4, #16]
  2f4084:	6a22      	ldr	r2, [r4, #32]
  2f4086:	6b9b      	ldr	r3, [r3, #56]
  2f4088:	1c28      	adds	r0, r5, #0
  2f408a:	4798      	blx	r3
  2f408c:	e7f1      	b.n	2f4072 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0x1a>
  2f408e:	682b      	ldr	r3, [r5, #0]
  2f4090:	1c28      	adds	r0, r5, #0
  2f4092:	6921      	ldr	r1, [r4, #16]
  2f4094:	6a22      	ldr	r2, [r4, #32]
  2f4096:	6b9b      	ldr	r3, [r3, #56]
  2f4098:	4798      	blx	r3
  2f409a:	1c28      	adds	r0, r5, #0
  2f409c:	f01a fe92 	bl	30edc4 <_ZN9Character18updateSubAnimationEv>
  2f40a0:	e7e7      	b.n	2f4072 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0x1a>
