/* _ZN14ScriptCommands14ActorWaitGetIn4skipEv
 * ScriptCommands::ActorWaitGetIn::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54043
 * Address: 0x002f3db1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54043
 * Status: analysis listing
 */

002f3db0 <_ZN14ScriptCommands14ActorWaitGetIn4skipEv>:
  2f3db0:	b570      	push	{r4, r5, r6, lr}
  2f3db2:	6843      	ldr	r3, [r0, #4]
  2f3db4:	69c1      	ldr	r1, [r0, #28]
  2f3db6:	1c18      	adds	r0, r3, #0
  2f3db8:	695d      	ldr	r5, [r3, #20]
  2f3dba:	f7f4 f85d 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3dbe:	1c04      	adds	r4, r0, #0
  2f3dc0:	f052 fb3c 	bl	34643c <_ZN7Vehicle13closeAllDoorsEv>
  2f3dc4:	1c28      	adds	r0, r5, #0
  2f3dc6:	1c21      	adds	r1, r4, #0
  2f3dc8:	f022 f8a8 	bl	315f1c <_ZN9Character13moveToVehicleEP7Vehicle>
  2f3dcc:	238c      	movs	r3, #140
  2f3dce:	00db      	lsls	r3, r3, #3
  2f3dd0:	2200      	movs	r2, #0
  2f3dd2:	50ea      	str	r2, [r5, r3]
  2f3dd4:	1c20      	adds	r0, r4, #0
  2f3dd6:	f053 fff5 	bl	347dc4 <_ZN7Vehicle8mobilizeEv>
  2f3dda:	bd70      	pop	{r4, r5, r6, pc}
