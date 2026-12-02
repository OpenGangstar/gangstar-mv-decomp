/* _ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi
 * AmbulanceSideMission::dropOff(glitch::core::vector3d<float>, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51518
 * Address: 0x002e2e71  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: AmbulanceSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51518
 * Status: analysis listing
 */

002e2e70 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi>:
  2e2e70:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e2e72:	465f      	mov	r7, fp
  2e2e74:	4656      	mov	r6, sl
  2e2e76:	464d      	mov	r5, r9
  2e2e78:	4644      	mov	r4, r8
  2e2e7a:	b4f0      	push	{r4, r5, r6, r7}
  2e2e7c:	4b48      	ldr	r3, [pc, #288]	(2e2fa0 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x130>)
  2e2e7e:	b087      	sub	sp, #28
  2e2e80:	1c05      	adds	r5, r0, #0
  2e2e82:	4698      	mov	r8, r3
  2e2e84:	2335      	movs	r3, #53
  2e2e86:	5cc3      	ldrb	r3, [r0, r3]
  2e2e88:	44f8      	add	r8, pc
  2e2e8a:	1c0e      	adds	r6, r1, #0
  2e2e8c:	4693      	mov	fp, r2
  2e2e8e:	2b00      	cmp	r3, #0
  2e2e90:	d020      	beq.n	2e2ed4 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x64>
  2e2e92:	4b44      	ldr	r3, [pc, #272]	(2e2fa4 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x134>)
  2e2e94:	4640      	mov	r0, r8
  2e2e96:	58c4      	ldr	r4, [r0, r3]
  2e2e98:	6820      	ldr	r0, [r4, #0]
  2e2e9a:	6803      	ldr	r3, [r0, #0]
  2e2e9c:	6c5b      	ldr	r3, [r3, #68]
  2e2e9e:	4798      	blx	r3
  2e2ea0:	4b41      	ldr	r3, [pc, #260]	(2e2fa8 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x138>)
  2e2ea2:	5cc3      	ldrb	r3, [r0, r3]
  2e2ea4:	2b00      	cmp	r3, #0
  2e2ea6:	d042      	beq.n	2e2f2e <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0xbe>
  2e2ea8:	6b2a      	ldr	r2, [r5, #48]
  2e2eaa:	465b      	mov	r3, fp
  2e2eac:	1ad2      	subs	r2, r2, r3
  2e2eae:	2396      	movs	r3, #150
  2e2eb0:	005b      	lsls	r3, r3, #1
  2e2eb2:	632a      	str	r2, [r5, #48]
  2e2eb4:	429a      	cmp	r2, r3
  2e2eb6:	dc05      	bgt.n	2e2ec4 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x54>
  2e2eb8:	2134      	movs	r1, #52
  2e2eba:	5c6b      	ldrb	r3, [r5, r1]
  2e2ebc:	2b00      	cmp	r3, #0
  2e2ebe:	d163      	bne.n	2e2f88 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x118>
  2e2ec0:	2a00      	cmp	r2, #0
  2e2ec2:	dd57      	ble.n	2e2f74 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x104>
  2e2ec4:	2000      	movs	r0, #0
  2e2ec6:	b007      	add	sp, #28
  2e2ec8:	bc3c      	pop	{r2, r3, r4, r5}
  2e2eca:	4690      	mov	r8, r2
  2e2ecc:	4699      	mov	r9, r3
  2e2ece:	46a2      	mov	sl, r4
  2e2ed0:	46ab      	mov	fp, r5
  2e2ed2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e2ed4:	6a43      	ldr	r3, [r0, #36]
  2e2ed6:	6a81      	ldr	r1, [r0, #40]
  2e2ed8:	1aca      	subs	r2, r1, r3
  2e2eda:	1092      	asrs	r2, r2, #2
  2e2edc:	2a00      	cmp	r2, #0
  2e2ede:	d0f1      	beq.n	2e2ec4 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x54>
  2e2ee0:	2035      	movs	r0, #53
  2e2ee2:	4682      	mov	sl, r0
  2e2ee4:	2001      	movs	r0, #1
  2e2ee6:	2200      	movs	r2, #0
  2e2ee8:	2400      	movs	r4, #0
  2e2eea:	af03      	add	r7, sp, #12
  2e2eec:	4681      	mov	r9, r0
  2e2eee:	0092      	lsls	r2, r2, #2
  2e2ef0:	5898      	ldr	r0, [r3, r2]
  2e2ef2:	2800      	cmp	r0, #0
  2e2ef4:	d010      	beq.n	2e2f18 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0xa8>
  2e2ef6:	6831      	ldr	r1, [r6, #0]
  2e2ef8:	1c38      	adds	r0, r7, #0
  2e2efa:	6039      	str	r1, [r7, #0]
  2e2efc:	6871      	ldr	r1, [r6, #4]
  2e2efe:	6079      	str	r1, [r7, #4]
  2e2f00:	68b1      	ldr	r1, [r6, #8]
  2e2f02:	60b9      	str	r1, [r7, #8]
  2e2f04:	5899      	ldr	r1, [r3, r2]
  2e2f06:	f001 f889 	bl	2e401c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>
  2e2f0a:	2800      	cmp	r0, #0
  2e2f0c:	d002      	beq.n	2e2f14 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0xa4>
  2e2f0e:	464b      	mov	r3, r9
  2e2f10:	4652      	mov	r2, sl
  2e2f12:	54ab      	strb	r3, [r5, r2]
  2e2f14:	6a6b      	ldr	r3, [r5, #36]
  2e2f16:	6aa9      	ldr	r1, [r5, #40]
  2e2f18:	1ac8      	subs	r0, r1, r3
  2e2f1a:	3401      	adds	r4, #1
  2e2f1c:	1080      	asrs	r0, r0, #2
  2e2f1e:	1c22      	adds	r2, r4, #0
  2e2f20:	4284      	cmp	r4, r0
  2e2f22:	d3e4      	bcc.n	2e2eee <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x7e>
  2e2f24:	2335      	movs	r3, #53
  2e2f26:	5ceb      	ldrb	r3, [r5, r3]
  2e2f28:	2b00      	cmp	r3, #0
  2e2f2a:	d0cb      	beq.n	2e2ec4 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x54>
  2e2f2c:	e7b1      	b.n	2e2e92 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x22>
  2e2f2e:	f025 ff2b 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e2f32:	214f      	movs	r1, #79
  2e2f34:	2200      	movs	r2, #0
  2e2f36:	f023 fef5 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2e2f3a:	f004 fe51 	bl	2e7be0 <_ZN6Script3runEv>
  2e2f3e:	6820      	ldr	r0, [r4, #0]
  2e2f40:	6803      	ldr	r3, [r0, #0]
  2e2f42:	6c5b      	ldr	r3, [r3, #68]
  2e2f44:	4798      	blx	r3
  2e2f46:	f064 ff09 	bl	347d5c <_ZN7Vehicle10immobilizeEv>
  2e2f4a:	2396      	movs	r3, #150
  2e2f4c:	009b      	lsls	r3, r3, #2
  2e2f4e:	632b      	str	r3, [r5, #48]
  2e2f50:	6833      	ldr	r3, [r6, #0]
  2e2f52:	4668      	mov	r0, sp
  2e2f54:	3524      	adds	r5, #36
  2e2f56:	9300      	str	r3, [sp, #0]
  2e2f58:	6873      	ldr	r3, [r6, #4]
  2e2f5a:	1c29      	adds	r1, r5, #0
  2e2f5c:	6043      	str	r3, [r0, #4]
  2e2f5e:	68b3      	ldr	r3, [r6, #8]
  2e2f60:	6083      	str	r3, [r0, #8]
  2e2f62:	f001 f8a7 	bl	2e40b4 <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10CheckpointSaIS6_EE>
  2e2f66:	2800      	cmp	r0, #0
  2e2f68:	d0ac      	beq.n	2e2ec4 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x54>
  2e2f6a:	1c28      	adds	r0, r5, #0
  2e2f6c:	f000 fea0 	bl	2e3cb0 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10CheckpointSaIS2_EE>
  2e2f70:	2000      	movs	r0, #0
  2e2f72:	e7a8      	b.n	2e2ec6 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x56>
  2e2f74:	2235      	movs	r2, #53
  2e2f76:	54ab      	strb	r3, [r5, r2]
  2e2f78:	6820      	ldr	r0, [r4, #0]
  2e2f7a:	6803      	ldr	r3, [r0, #0]
  2e2f7c:	6c5b      	ldr	r3, [r3, #68]
  2e2f7e:	4798      	blx	r3
  2e2f80:	f064 ff20 	bl	347dc4 <_ZN7Vehicle8mobilizeEv>
  2e2f84:	2001      	movs	r0, #1
  2e2f86:	e79e      	b.n	2e2ec6 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x56>
  2e2f88:	2300      	movs	r3, #0
  2e2f8a:	546b      	strb	r3, [r5, r1]
  2e2f8c:	f025 fefc 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e2f90:	214e      	movs	r1, #78
  2e2f92:	2200      	movs	r2, #0
  2e2f94:	f023 fec6 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2e2f98:	f004 fe22 	bl	2e7be0 <_ZN6Script3runEv>
  2e2f9c:	2000      	movs	r0, #0
  2e2f9e:	e792      	b.n	2e2ec6 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x56>
  2e2fa0:	00390cfc 	.word	0x00390cfc
  2e2fa4:	00002844 	.word	0x00002844
  2e2fa8:	000003fb 	.word	0x000003fb
