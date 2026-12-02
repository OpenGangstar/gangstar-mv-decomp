/* _ZN14ScriptCommands8ActorRun6createEP6Script
 * ScriptCommands::ActorRun::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57255
 * Address: 0x002fa961  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57255
 * Status: analysis listing
 */

002fa960 <_ZN14ScriptCommands8ActorRun6createEP6Script>:
  2fa960:	b570      	push	{r4, r5, r6, lr}
  2fa962:	4b08      	ldr	r3, [pc, #32]	(2fa984 <_ZN14ScriptCommands8ActorRun6createEP6Script+0x24>)
  2fa964:	4908      	ldr	r1, [pc, #32]	(2fa988 <_ZN14ScriptCommands8ActorRun6createEP6Script+0x28>)
  2fa966:	1c05      	adds	r5, r0, #0
  2fa968:	447b      	add	r3, pc
  2fa96a:	1859      	adds	r1, r3, r1
  2fa96c:	4a07      	ldr	r2, [pc, #28]	(2fa98c <_ZN14ScriptCommands8ActorRun6createEP6Script+0x2c>)
  2fa96e:	201c      	movs	r0, #28
  2fa970:	2301      	movs	r3, #1
  2fa972:	f786 fdd5 	bl	281520 <_Z11CustomAllocjPKcii>
  2fa976:	1c29      	adds	r1, r5, #0
  2fa978:	1c04      	adds	r4, r0, #0
  2fa97a:	f7ee fd57 	bl	2e942c <_ZN14ScriptCommands8ActorRunC1EP6Script>
  2fa97e:	1c20      	adds	r0, r4, #0
  2fa980:	bd70      	pop	{r4, r5, r6, pc}
  2fa982:	46c0      	nop			(mov r8, r8)
  2fa984:	0037921c 	.word	0x0037921c
  2fa988:	fff48c28 	.word	0xfff48c28
  2fa98c:	000007e5 	.word	0x000007e5
