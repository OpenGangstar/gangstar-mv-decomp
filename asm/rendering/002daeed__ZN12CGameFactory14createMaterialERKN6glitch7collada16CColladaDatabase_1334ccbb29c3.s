/* _ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE
 * CGameFactory::createMaterial(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SMaterial*, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69338
 * Address: 0x002daeed  Size: 0x428
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameFactory
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69338
 * Status: analysis listing
 */

002daeec <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE>:
  2daeec:	b5f0      	push	{r4, r5, r6, r7, lr}
  2daeee:	465f      	mov	r7, fp
  2daef0:	4656      	mov	r6, sl
  2daef2:	464d      	mov	r5, r9
  2daef4:	4644      	mov	r4, r8
  2daef6:	b4f0      	push	{r4, r5, r6, r7}
  2daef8:	4ca3      	ldr	r4, [pc, #652]	(2db188 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x29c>)
  2daefa:	b0a3      	sub	sp, #140
  2daefc:	9104      	str	r1, [sp, #16]
  2daefe:	46a2      	mov	sl, r4
  2daf00:	49a2      	ldr	r1, [pc, #648]	(2db18c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2a0>)
  2daf02:	44fa      	add	sl, pc
  2daf04:	9207      	str	r2, [sp, #28]
  2daf06:	4652      	mov	r2, sl
  2daf08:	9308      	str	r3, [sp, #32]
  2daf0a:	5853      	ldr	r3, [r2, r1]
  2daf0c:	4da0      	ldr	r5, [pc, #640]	(2db190 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2a4>)
  2daf0e:	9006      	str	r0, [sp, #24]
  2daf10:	681b      	ldr	r3, [r3, #0]
  2daf12:	982d      	ldr	r0, [sp, #180]
  2daf14:	4455      	add	r5, sl
  2daf16:	9321      	str	r3, [sp, #132]
  2daf18:	900a      	str	r0, [sp, #40]
  2daf1a:	466b      	mov	r3, sp
  2daf1c:	1de8      	adds	r0, r5, #7
  2daf1e:	337c      	adds	r3, #124
  2daf20:	ac1b      	add	r4, sp, #108
  2daf22:	4681      	mov	r9, r0
  2daf24:	9105      	str	r1, [sp, #20]
  2daf26:	6163      	str	r3, [r4, #20]
  2daf28:	1c29      	adds	r1, r5, #0
  2daf2a:	464a      	mov	r2, r9
  2daf2c:	6124      	str	r4, [r4, #16]
  2daf2e:	1c20      	adds	r0, r4, #0
  2daf30:	9e2c      	ldr	r6, [sp, #176]
  2daf32:	9303      	str	r3, [sp, #12]
  2daf34:	f7ad fd8c 	bl	288a50 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE19_M_range_initializeEPKcS9_>
  2daf38:	4996      	ldr	r1, [pc, #600]	(2db194 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2a8>)
  2daf3a:	ab12      	add	r3, sp, #72
  2daf3c:	1c0a      	adds	r2, r1, #0
  2daf3e:	4452      	add	r2, sl
  2daf40:	9212      	str	r2, [sp, #72]
  2daf42:	4a95      	ldr	r2, [pc, #596]	(2db198 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2ac>)
  2daf44:	9109      	str	r1, [sp, #36]
  2daf46:	4452      	add	r2, sl
  2daf48:	605a      	str	r2, [r3, #4]
  2daf4a:	4a94      	ldr	r2, [pc, #592]	(2db19c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2b0>)
  2daf4c:	4452      	add	r2, sl
  2daf4e:	609a      	str	r2, [r3, #8]
  2daf50:	6933      	ldr	r3, [r6, #16]
  2daf52:	2b00      	cmp	r3, #0
  2daf54:	dd3a      	ble.n	2dafcc <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0xe0>
  2daf56:	2700      	movs	r7, #0
  2daf58:	46ab      	mov	fp, r5
  2daf5a:	46a0      	mov	r8, r4
  2daf5c:	1c3d      	adds	r5, r7, #0
  2daf5e:	e003      	b.n	2daf68 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x7c>
  2daf60:	3501      	adds	r5, #1
  2daf62:	3718      	adds	r7, #24
  2daf64:	429d      	cmp	r5, r3
  2daf66:	da30      	bge.n	2dafca <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0xde>
  2daf68:	6972      	ldr	r2, [r6, #20]
  2daf6a:	19d2      	adds	r2, r2, r7
  2daf6c:	6891      	ldr	r1, [r2, #8]
  2daf6e:	290b      	cmp	r1, #11
  2daf70:	d1f6      	bne.n	2daf60 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x74>
  2daf72:	6952      	ldr	r2, [r2, #20]
  2daf74:	6812      	ldr	r2, [r2, #0]
  2daf76:	2a00      	cmp	r2, #0
  2daf78:	d0f2      	beq.n	2daf60 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x74>
  2daf7a:	6812      	ldr	r2, [r2, #0]
  2daf7c:	6914      	ldr	r4, [r2, #16]
  2daf7e:	2c00      	cmp	r4, #0
  2daf80:	d0ee      	beq.n	2daf60 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x74>
  2daf82:	6863      	ldr	r3, [r4, #4]
  2daf84:	1c21      	adds	r1, r4, #0
  2daf86:	310c      	adds	r1, #12
  2daf88:	3301      	adds	r3, #1
  2daf8a:	6063      	str	r3, [r4, #4]
  2daf8c:	4588      	cmp	r8, r1
  2daf8e:	d009      	beq.n	2dafa4 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0xb8>
  2daf90:	6a22      	ldr	r2, [r4, #32]
  2daf92:	1c23      	adds	r3, r4, #0
  2daf94:	331c      	adds	r3, #28
  2daf96:	429a      	cmp	r2, r3
  2daf98:	d000      	beq.n	2daf9c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0xb0>
  2daf9a:	68e1      	ldr	r1, [r4, #12]
  2daf9c:	69e2      	ldr	r2, [r4, #28]
  2daf9e:	4640      	mov	r0, r8
  2dafa0:	f7b0 feba 	bl	28bd18 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE9_M_assignEPKcS9_>
  2dafa4:	4641      	mov	r1, r8
  2dafa6:	690a      	ldr	r2, [r1, #16]
  2dafa8:	9803      	ldr	r0, [sp, #12]
  2dafaa:	6949      	ldr	r1, [r1, #20]
  2dafac:	4643      	mov	r3, r8
  2dafae:	4281      	cmp	r1, r0
  2dafb0:	d001      	beq.n	2dafb6 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0xca>
  2dafb2:	4641      	mov	r1, r8
  2dafb4:	680b      	ldr	r3, [r1, #0]
  2dafb6:	429a      	cmp	r2, r3
  2dafb8:	d059      	beq.n	2db06e <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x182>
  2dafba:	1c20      	adds	r0, r4, #0
  2dafbc:	f7a7 f896 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dafc0:	6933      	ldr	r3, [r6, #16]
  2dafc2:	3501      	adds	r5, #1
  2dafc4:	3718      	adds	r7, #24
  2dafc6:	429d      	cmp	r5, r3
  2dafc8:	dbce      	blt.n	2daf68 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x7c>
  2dafca:	4644      	mov	r4, r8
  2dafcc:	4a74      	ldr	r2, [pc, #464]	(2db1a0 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2b4>)
  2dafce:	4653      	mov	r3, sl
  2dafd0:	4691      	mov	r9, r2
  2dafd2:	444b      	add	r3, r9
  2dafd4:	681f      	ldr	r7, [r3, #0]
  2dafd6:	687d      	ldr	r5, [r7, #4]
  2dafd8:	46b8      	mov	r8, r7
  2dafda:	2d00      	cmp	r5, #0
  2dafdc:	d105      	bne.n	2dafea <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0xfe>
  2dafde:	e01d      	b.n	2db01c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x130>
  2dafe0:	68ab      	ldr	r3, [r5, #8]
  2dafe2:	2b00      	cmp	r3, #0
  2dafe4:	d00c      	beq.n	2db000 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x114>
  2dafe6:	1c2f      	adds	r7, r5, #0
  2dafe8:	1c1d      	adds	r5, r3, #0
  2dafea:	1c28      	adds	r0, r5, #0
  2dafec:	3010      	adds	r0, #16
  2dafee:	1c21      	adds	r1, r4, #0
  2daff0:	f7ff fcac 	bl	2da94c <_ZStltIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEbRKSbIT_T0_T1_ESD_>
  2daff4:	2800      	cmp	r0, #0
  2daff6:	d0f3      	beq.n	2dafe0 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0xf4>
  2daff8:	68eb      	ldr	r3, [r5, #12]
  2daffa:	1c3d      	adds	r5, r7, #0
  2daffc:	2b00      	cmp	r3, #0
  2daffe:	d1f2      	bne.n	2dafe6 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0xfa>
  2db000:	4650      	mov	r0, sl
  2db002:	4448      	add	r0, r9
  2db004:	46a8      	mov	r8, r5
  2db006:	6805      	ldr	r5, [r0, #0]
  2db008:	45a8      	cmp	r8, r5
  2db00a:	d007      	beq.n	2db01c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x130>
  2db00c:	4641      	mov	r1, r8
  2db00e:	3110      	adds	r1, #16
  2db010:	1c20      	adds	r0, r4, #0
  2db012:	f7ff fc9b 	bl	2da94c <_ZStltIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEbRKSbIT_T0_T1_ESD_>
  2db016:	2800      	cmp	r0, #0
  2db018:	d000      	beq.n	2db01c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x130>
  2db01a:	46a8      	mov	r8, r5
  2db01c:	4651      	mov	r1, sl
  2db01e:	4449      	add	r1, r9
  2db020:	680b      	ldr	r3, [r1, #0]
  2db022:	4598      	cmp	r8, r3
  2db024:	d029      	beq.n	2db07a <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x18e>
  2db026:	1c20      	adds	r0, r4, #0
  2db028:	f7ff fef2 	bl	2dae10 <_ZNSt3mapISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEN5boost13intrusive_ptrINS2_5video9CMaterialEEESt4lessIS8_ESaISt4pairIKS8_SD_EEEixIS8_EERSD_RKT_.clone.4>
  2db02c:	9a06      	ldr	r2, [sp, #24]
  2db02e:	6803      	ldr	r3, [r0, #0]
  2db030:	6013      	str	r3, [r2, #0]
  2db032:	2b00      	cmp	r3, #0
  2db034:	d002      	beq.n	2db03c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x150>
  2db036:	681a      	ldr	r2, [r3, #0]
  2db038:	3201      	adds	r2, #1
  2db03a:	601a      	str	r2, [r3, #0]
  2db03c:	6963      	ldr	r3, [r4, #20]
  2db03e:	9903      	ldr	r1, [sp, #12]
  2db040:	428b      	cmp	r3, r1
  2db042:	d004      	beq.n	2db04e <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x162>
  2db044:	981b      	ldr	r0, [sp, #108]
  2db046:	2800      	cmp	r0, #0
  2db048:	d001      	beq.n	2db04e <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x162>
  2db04a:	f7a6 fa03 	bl	281454 <_Z10GlitchFreePv>
  2db04e:	9c05      	ldr	r4, [sp, #20]
  2db050:	4652      	mov	r2, sl
  2db052:	9806      	ldr	r0, [sp, #24]
  2db054:	5913      	ldr	r3, [r2, r4]
  2db056:	9a21      	ldr	r2, [sp, #132]
  2db058:	681b      	ldr	r3, [r3, #0]
  2db05a:	429a      	cmp	r2, r3
  2db05c:	d000      	beq.n	2db060 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x174>
  2db05e:	e151      	b.n	2db304 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x418>
  2db060:	b023      	add	sp, #140
  2db062:	bc3c      	pop	{r2, r3, r4, r5}
  2db064:	4690      	mov	r8, r2
  2db066:	4699      	mov	r9, r3
  2db068:	46a2      	mov	sl, r4
  2db06a:	46ab      	mov	fp, r5
  2db06c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2db06e:	4640      	mov	r0, r8
  2db070:	4659      	mov	r1, fp
  2db072:	464a      	mov	r2, r9
  2db074:	f7b0 fe50 	bl	28bd18 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE9_M_assignEPKcS9_>
  2db078:	e79f      	b.n	2dafba <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0xce>
  2db07a:	980a      	ldr	r0, [sp, #40]
  2db07c:	ab1a      	add	r3, sp, #104
  2db07e:	9904      	ldr	r1, [sp, #16]
  2db080:	9001      	str	r0, [sp, #4]
  2db082:	469b      	mov	fp, r3
  2db084:	1c18      	adds	r0, r3, #0
  2db086:	9a07      	ldr	r2, [sp, #28]
  2db088:	9b08      	ldr	r3, [sp, #32]
  2db08a:	9600      	str	r6, [sp, #0]
  2db08c:	f1a8 fe2c 	bl	483ce8 <_ZN6glitch7collada15CColladaFactory14createMaterialERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverEPNS0_9SMaterialEPNS0_14CRootSceneNodeE>
  2db090:	6933      	ldr	r3, [r6, #16]
  2db092:	2100      	movs	r1, #0
  2db094:	910d      	str	r1, [sp, #52]
  2db096:	2b00      	cmp	r3, #0
  2db098:	dc00      	bgt.n	2db09c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x1b0>
  2db09a:	e0fa      	b.n	2db292 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x3a6>
  2db09c:	2200      	movs	r2, #0
  2db09e:	4690      	mov	r8, r2
  2db0a0:	4668      	mov	r0, sp
  2db0a2:	4669      	mov	r1, sp
  2db0a4:	2201      	movs	r2, #1
  2db0a6:	3064      	adds	r0, #100
  2db0a8:	3160      	adds	r1, #96
  2db0aa:	4252      	negs	r2, r2
  2db0ac:	900e      	str	r0, [sp, #56]
  2db0ae:	910b      	str	r1, [sp, #44]
  2db0b0:	9207      	str	r2, [sp, #28]
  2db0b2:	3808      	subs	r0, #8
  2db0b4:	4669      	mov	r1, sp
  2db0b6:	4652      	mov	r2, sl
  2db0b8:	900c      	str	r0, [sp, #48]
  2db0ba:	9110      	str	r1, [sp, #64]
  2db0bc:	4647      	mov	r7, r8
  2db0be:	4645      	mov	r5, r8
  2db0c0:	920f      	str	r2, [sp, #60]
  2db0c2:	9411      	str	r4, [sp, #68]
  2db0c4:	e004      	b.n	2db0d0 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x1e4>
  2db0c6:	3501      	adds	r5, #1
  2db0c8:	3718      	adds	r7, #24
  2db0ca:	429d      	cmp	r5, r3
  2db0cc:	db00      	blt.n	2db0d0 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x1e4>
  2db0ce:	e0dd      	b.n	2db28c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x3a0>
  2db0d0:	6972      	ldr	r2, [r6, #20]
  2db0d2:	19d2      	adds	r2, r2, r7
  2db0d4:	6891      	ldr	r1, [r2, #8]
  2db0d6:	290b      	cmp	r1, #11
  2db0d8:	d1f5      	bne.n	2db0c6 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x1da>
  2db0da:	6952      	ldr	r2, [r2, #20]
  2db0dc:	6812      	ldr	r2, [r2, #0]
  2db0de:	2a00      	cmp	r2, #0
  2db0e0:	d0f1      	beq.n	2db0c6 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x1da>
  2db0e2:	6813      	ldr	r3, [r2, #0]
  2db0e4:	691b      	ldr	r3, [r3, #16]
  2db0e6:	4698      	mov	r8, r3
  2db0e8:	2b00      	cmp	r3, #0
  2db0ea:	d05f      	beq.n	2db1ac <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2c0>
  2db0ec:	685b      	ldr	r3, [r3, #4]
  2db0ee:	4640      	mov	r0, r8
  2db0f0:	a913      	add	r1, sp, #76
  2db0f2:	3301      	adds	r3, #1
  2db0f4:	6043      	str	r3, [r0, #4]
  2db0f6:	468a      	mov	sl, r1
  2db0f8:	9b0f      	ldr	r3, [sp, #60]
  2db0fa:	9909      	ldr	r1, [sp, #36]
  2db0fc:	466a      	mov	r2, sp
  2db0fe:	4644      	mov	r4, r8
  2db100:	185b      	adds	r3, r3, r1
  2db102:	301c      	adds	r0, #28
  2db104:	3254      	adds	r2, #84
  2db106:	9008      	str	r0, [sp, #32]
  2db108:	340c      	adds	r4, #12
  2db10a:	9304      	str	r3, [sp, #16]
  2db10c:	920a      	str	r2, [sp, #40]
  2db10e:	6922      	ldr	r2, [r4, #16]
  2db110:	46b9      	mov	r9, r7
  2db112:	9908      	ldr	r1, [sp, #32]
  2db114:	1c37      	adds	r7, r6, #0
  2db116:	1c16      	adds	r6, r2, #0
  2db118:	6962      	ldr	r2, [r4, #20]
  2db11a:	1c2b      	adds	r3, r5, #0
  2db11c:	200a      	movs	r0, #10
  2db11e:	4655      	mov	r5, sl
  2db120:	46c2      	mov	sl, r8
  2db122:	4698      	mov	r8, r3
  2db124:	1c23      	adds	r3, r4, #0
  2db126:	428a      	cmp	r2, r1
  2db128:	d000      	beq.n	2db12c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x240>
  2db12a:	6823      	ldr	r3, [r4, #0]
  2db12c:	1af3      	subs	r3, r6, r3
  2db12e:	2b00      	cmp	r3, #0
  2db130:	d01d      	beq.n	2db16e <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x282>
  2db132:	4298      	cmp	r0, r3
  2db134:	d81b      	bhi.n	2db16e <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x282>
  2db136:	9b08      	ldr	r3, [sp, #32]
  2db138:	1c21      	adds	r1, r4, #0
  2db13a:	429a      	cmp	r2, r3
  2db13c:	d000      	beq.n	2db140 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x254>
  2db13e:	6821      	ldr	r1, [r4, #0]
  2db140:	9a04      	ldr	r2, [sp, #16]
  2db142:	1813      	adds	r3, r2, r0
  2db144:	9810      	ldr	r0, [sp, #64]
  2db146:	2200      	movs	r2, #0
  2db148:	7002      	strb	r2, [r0, #0]
  2db14a:	9a04      	ldr	r2, [sp, #16]
  2db14c:	1c08      	adds	r0, r1, #0
  2db14e:	1c31      	adds	r1, r6, #0
  2db150:	f7ff f922 	bl	2da398 <_ZSt6searchIPKcS1_N9stlp_priv10_Eq_traitsISt11char_traitsIcEEEET_S7_S7_T0_S8_T1_>
  2db154:	6926      	ldr	r6, [r4, #16]
  2db156:	42b0      	cmp	r0, r6
  2db158:	d009      	beq.n	2db16e <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x282>
  2db15a:	6962      	ldr	r2, [r4, #20]
  2db15c:	9908      	ldr	r1, [sp, #32]
  2db15e:	1c23      	adds	r3, r4, #0
  2db160:	4291      	cmp	r1, r2
  2db162:	d000      	beq.n	2db166 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x27a>
  2db164:	6823      	ldr	r3, [r4, #0]
  2db166:	1ac3      	subs	r3, r0, r3
  2db168:	3301      	adds	r3, #1
  2db16a:	d000      	beq.n	2db16e <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x282>
  2db16c:	e0b8      	b.n	2db2e0 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x3f4>
  2db16e:	9b0a      	ldr	r3, [sp, #40]
  2db170:	429d      	cmp	r5, r3
  2db172:	d017      	beq.n	2db1a4 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2b8>
  2db174:	cd01      	ldmia	r5!, {r0}
  2db176:	9004      	str	r0, [sp, #16]
  2db178:	f7a3 e98a 	blx	27e490 <_stack+0x1fe490>
  2db17c:	6962      	ldr	r2, [r4, #20]
  2db17e:	9908      	ldr	r1, [sp, #32]
  2db180:	1c23      	adds	r3, r4, #0
  2db182:	428a      	cmp	r2, r1
  2db184:	d1d1      	bne.n	2db12a <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x23e>
  2db186:	e7d1      	b.n	2db12c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x240>
  2db188:	00398c82 	.word	0x00398c82
  2db18c:	00002ec8 	.word	0x00002ec8
  2db190:	fff477dc 	.word	0xfff477dc
  2db194:	fff477e4 	.word	0xfff477e4
  2db198:	fff477f0 	.word	0xfff477f0
  2db19c:	fff477fc 	.word	0xfff477fc
  2db1a0:	00001bb8 	.word	0x00001bb8
  2db1a4:	4645      	mov	r5, r8
  2db1a6:	1c3e      	adds	r6, r7, #0
  2db1a8:	46d0      	mov	r8, sl
  2db1aa:	464f      	mov	r7, r9
  2db1ac:	990d      	ldr	r1, [sp, #52]
  2db1ae:	2900      	cmp	r1, #0
  2db1b0:	d160      	bne.n	2db274 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x388>
  2db1b2:	9b0e      	ldr	r3, [sp, #56]
  2db1b4:	4642      	mov	r2, r8
  2db1b6:	601a      	str	r2, [r3, #0]
  2db1b8:	2a00      	cmp	r2, #0
  2db1ba:	d002      	beq.n	2db1c2 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2d6>
  2db1bc:	6853      	ldr	r3, [r2, #4]
  2db1be:	3301      	adds	r3, #1
  2db1c0:	6053      	str	r3, [r2, #4]
  2db1c2:	465c      	mov	r4, fp
  2db1c4:	6823      	ldr	r3, [r4, #0]
  2db1c6:	2102      	movs	r1, #2
  2db1c8:	2200      	movs	r2, #0
  2db1ca:	6858      	ldr	r0, [r3, #4]
  2db1cc:	f15e f8a4 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2db1d0:	1c01      	adds	r1, r0, #0
  2db1d2:	484d      	ldr	r0, [pc, #308]	(2db308 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x41c>)
  2db1d4:	4281      	cmp	r1, r0
  2db1d6:	d004      	beq.n	2db1e2 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2f6>
  2db1d8:	6820      	ldr	r0, [r4, #0]
  2db1da:	2200      	movs	r2, #0
  2db1dc:	9b0e      	ldr	r3, [sp, #56]
  2db1de:	f15c fe3d 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2db1e2:	990e      	ldr	r1, [sp, #56]
  2db1e4:	6808      	ldr	r0, [r1, #0]
  2db1e6:	2800      	cmp	r0, #0
  2db1e8:	d001      	beq.n	2db1ee <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x302>
  2db1ea:	f7a6 ff7f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2db1ee:	466a      	mov	r2, sp
  2db1f0:	231c      	movs	r3, #28
  2db1f2:	5c9b      	ldrb	r3, [r3, r2]
  2db1f4:	9a0b      	ldr	r2, [sp, #44]
  2db1f6:	201c      	movs	r0, #28
  2db1f8:	466c      	mov	r4, sp
  2db1fa:	7013      	strb	r3, [r2, #0]
  2db1fc:	5d04      	ldrb	r4, [r0, r4]
  2db1fe:	211c      	movs	r1, #28
  2db200:	4668      	mov	r0, sp
  2db202:	7054      	strb	r4, [r2, #1]
  2db204:	5c08      	ldrb	r0, [r1, r0]
  2db206:	4669      	mov	r1, sp
  2db208:	466c      	mov	r4, sp
  2db20a:	7090      	strb	r0, [r2, #2]
  2db20c:	221c      	movs	r2, #28
  2db20e:	5c51      	ldrb	r1, [r2, r1]
  2db210:	9a0b      	ldr	r2, [sp, #44]
  2db212:	4658      	mov	r0, fp
  2db214:	70d1      	strb	r1, [r2, #3]
  2db216:	9b0b      	ldr	r3, [sp, #44]
  2db218:	2106      	movs	r1, #6
  2db21a:	681a      	ldr	r2, [r3, #0]
  2db21c:	f7ff fac8 	bl	2da7b0 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_>
  2db220:	201c      	movs	r0, #28
  2db222:	5d00      	ldrb	r0, [r0, r4]
  2db224:	9c0c      	ldr	r4, [sp, #48]
  2db226:	221c      	movs	r2, #28
  2db228:	4669      	mov	r1, sp
  2db22a:	7020      	strb	r0, [r4, #0]
  2db22c:	5c51      	ldrb	r1, [r2, r1]
  2db22e:	231c      	movs	r3, #28
  2db230:	466a      	mov	r2, sp
  2db232:	7061      	strb	r1, [r4, #1]
  2db234:	5c9a      	ldrb	r2, [r3, r2]
  2db236:	466b      	mov	r3, sp
  2db238:	4658      	mov	r0, fp
  2db23a:	70a2      	strb	r2, [r4, #2]
  2db23c:	241c      	movs	r4, #28
  2db23e:	5ce3      	ldrb	r3, [r4, r3]
  2db240:	9c0c      	ldr	r4, [sp, #48]
  2db242:	2105      	movs	r1, #5
  2db244:	70e3      	strb	r3, [r4, #3]
  2db246:	6822      	ldr	r2, [r4, #0]
  2db248:	f7ff fab2 	bl	2da7b0 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_>
  2db24c:	4658      	mov	r0, fp
  2db24e:	6803      	ldr	r3, [r0, #0]
  2db250:	24fc      	movs	r4, #252
  2db252:	05a4      	lsls	r4, r4, #22
  2db254:	9415      	str	r4, [sp, #84]
  2db256:	210a      	movs	r1, #10
  2db258:	2200      	movs	r2, #0
  2db25a:	6858      	ldr	r0, [r3, #4]
  2db25c:	f15e f85c 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2db260:	4a29      	ldr	r2, [pc, #164]	(2db308 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x41c>)
  2db262:	1c01      	adds	r1, r0, #0
  2db264:	4290      	cmp	r0, r2
  2db266:	d005      	beq.n	2db274 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x388>
  2db268:	465b      	mov	r3, fp
  2db26a:	6818      	ldr	r0, [r3, #0]
  2db26c:	2200      	movs	r2, #0
  2db26e:	ab15      	add	r3, sp, #84
  2db270:	f158 fc92 	bl	433b98 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  2db274:	4644      	mov	r4, r8
  2db276:	2c00      	cmp	r4, #0
  2db278:	d002      	beq.n	2db280 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x394>
  2db27a:	4640      	mov	r0, r8
  2db27c:	f7a6 ff36 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2db280:	6933      	ldr	r3, [r6, #16]
  2db282:	3501      	adds	r5, #1
  2db284:	3718      	adds	r7, #24
  2db286:	429d      	cmp	r5, r3
  2db288:	da00      	bge.n	2db28c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x3a0>
  2db28a:	e721      	b.n	2db0d0 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x1e4>
  2db28c:	980f      	ldr	r0, [sp, #60]
  2db28e:	9c11      	ldr	r4, [sp, #68]
  2db290:	4682      	mov	sl, r0
  2db292:	4b1e      	ldr	r3, [pc, #120]	(2db30c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x420>)
  2db294:	4651      	mov	r1, sl
  2db296:	58cb      	ldr	r3, [r1, r3]
  2db298:	781b      	ldrb	r3, [r3, #0]
  2db29a:	2b00      	cmp	r3, #0
  2db29c:	d002      	beq.n	2db2a4 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x3b8>
  2db29e:	9a0d      	ldr	r2, [sp, #52]
  2db2a0:	2a00      	cmp	r2, #0
  2db2a2:	d024      	beq.n	2db2ee <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x402>
  2db2a4:	1c20      	adds	r0, r4, #0
  2db2a6:	f7ff fdb3 	bl	2dae10 <_ZNSt3mapISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEN5boost13intrusive_ptrINS2_5video9CMaterialEEESt4lessIS8_ESaISt4pairIKS8_SD_EEEixIS8_EERSD_RKT_.clone.4>
  2db2aa:	9b1a      	ldr	r3, [sp, #104]
  2db2ac:	2200      	movs	r2, #0
  2db2ae:	9316      	str	r3, [sp, #88]
  2db2b0:	2b00      	cmp	r3, #0
  2db2b2:	d003      	beq.n	2db2bc <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x3d0>
  2db2b4:	681a      	ldr	r2, [r3, #0]
  2db2b6:	3201      	adds	r2, #1
  2db2b8:	601a      	str	r2, [r3, #0]
  2db2ba:	9a16      	ldr	r2, [sp, #88]
  2db2bc:	6803      	ldr	r3, [r0, #0]
  2db2be:	9316      	str	r3, [sp, #88]
  2db2c0:	6002      	str	r2, [r0, #0]
  2db2c2:	a816      	add	r0, sp, #88
  2db2c4:	f7a8 fc7e 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2db2c8:	9b1a      	ldr	r3, [sp, #104]
  2db2ca:	9806      	ldr	r0, [sp, #24]
  2db2cc:	6003      	str	r3, [r0, #0]
  2db2ce:	2b00      	cmp	r3, #0
  2db2d0:	d002      	beq.n	2db2d8 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x3ec>
  2db2d2:	681a      	ldr	r2, [r3, #0]
  2db2d4:	3201      	adds	r2, #1
  2db2d6:	601a      	str	r2, [r3, #0]
  2db2d8:	4658      	mov	r0, fp
  2db2da:	f7a8 fc73 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2db2de:	e6ad      	b.n	2db03c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x150>
  2db2e0:	2201      	movs	r2, #1
  2db2e2:	4645      	mov	r5, r8
  2db2e4:	1c3e      	adds	r6, r7, #0
  2db2e6:	46d0      	mov	r8, sl
  2db2e8:	464f      	mov	r7, r9
  2db2ea:	920d      	str	r2, [sp, #52]
  2db2ec:	e7c5      	b.n	2db27a <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x38e>
  2db2ee:	9b1a      	ldr	r3, [sp, #104]
  2db2f0:	4907      	ldr	r1, [pc, #28]	(2db310 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x424>)
  2db2f2:	6858      	ldr	r0, [r3, #4]
  2db2f4:	4451      	add	r1, sl
  2db2f6:	f161 fa55 	bl	43c7a4 <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  2db2fa:	28ff      	cmp	r0, #255
  2db2fc:	d0d2      	beq.n	2db2a4 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x3b8>
  2db2fe:	9b1a      	ldr	r3, [sp, #104]
  2db300:	7218      	strb	r0, [r3, #8]
  2db302:	e7cf      	b.n	2db2a4 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x3b8>
  2db304:	f7a3 eaa4 	blx	27e850 <_stack+0x1fe850>
  2db308:	0000ffff 	.word	0x0000ffff
  2db30c:	00000b2c 	.word	0x00000b2c
  2db310:	fff47790 	.word	0xfff47790
