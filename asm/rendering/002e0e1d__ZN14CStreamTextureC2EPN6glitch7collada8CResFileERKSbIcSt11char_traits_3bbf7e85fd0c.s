/* _ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc
 * CStreamTexture::CStreamTexture(glitch::collada::CResFile*, std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&, glitch::io::IReadFile*, glitch::video::CTextureManager*, glitch::collada::SImage*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50303
 * Address: 0x002e0e1d  Size: 0x5f4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50303
 * Status: analysis listing
 */

002e0e1c <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc>:
  2e0e1c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e0e1e:	465f      	mov	r7, fp
  2e0e20:	4656      	mov	r6, sl
  2e0e22:	464d      	mov	r5, r9
  2e0e24:	4644      	mov	r4, r8
  2e0e26:	b4f0      	push	{r4, r5, r6, r7}
  2e0e28:	4cbd      	ldr	r4, [pc, #756]	(2e1120 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x304>)
  2e0e2a:	49be      	ldr	r1, [pc, #760]	(2e1124 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x308>)
  2e0e2c:	1c16      	adds	r6, r2, #0
  2e0e2e:	44a5      	add	sp, r4
  2e0e30:	4469      	add	r1, sp
  2e0e32:	6809      	ldr	r1, [r1, #0]
  2e0e34:	4abc      	ldr	r2, [pc, #752]	(2e1128 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x30c>)
  2e0e36:	238d      	movs	r3, #141
  2e0e38:	9106      	str	r1, [sp, #24]
  2e0e3a:	446a      	add	r2, sp
  2e0e3c:	6812      	ldr	r2, [r2, #0]
  2e0e3e:	011b      	lsls	r3, r3, #4
  2e0e40:	4dba      	ldr	r5, [pc, #744]	(2e112c <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x310>)
  2e0e42:	920b      	str	r2, [sp, #44]
  2e0e44:	446b      	add	r3, sp
  2e0e46:	681b      	ldr	r3, [r3, #0]
  2e0e48:	49b9      	ldr	r1, [pc, #740]	(2e1130 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x314>)
  2e0e4a:	447d      	add	r5, pc
  2e0e4c:	9305      	str	r3, [sp, #20]
  2e0e4e:	586b      	ldr	r3, [r5, r1]
  2e0e50:	4ab8      	ldr	r2, [pc, #736]	(2e1134 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x318>)
  2e0e52:	9108      	str	r1, [sp, #32]
  2e0e54:	681b      	ldr	r3, [r3, #0]
  2e0e56:	446a      	add	r2, sp
  2e0e58:	2700      	movs	r7, #0
  2e0e5a:	6013      	str	r3, [r2, #0]
  2e0e5c:	1c03      	adds	r3, r0, #0
  2e0e5e:	3304      	adds	r3, #4
  2e0e60:	469a      	mov	sl, r3
  2e0e62:	1c01      	adds	r1, r0, #0
  2e0e64:	3b04      	subs	r3, #4
  2e0e66:	c380      	stmia	r3!, {r7}
  2e0e68:	3114      	adds	r1, #20
  2e0e6a:	1c04      	adds	r4, r0, #0
  2e0e6c:	6143      	str	r3, [r0, #20]
  2e0e6e:	9107      	str	r1, [sp, #28]
  2e0e70:	6181      	str	r1, [r0, #24]
  2e0e72:	4650      	mov	r0, sl
  2e0e74:	2110      	movs	r1, #16
  2e0e76:	f7a8 fe5f 	bl	289b38 <_ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj>
  2e0e7a:	6963      	ldr	r3, [r4, #20]
  2e0e7c:	701f      	strb	r7, [r3, #0]
  2e0e7e:	231c      	movs	r3, #28
  2e0e80:	191b      	adds	r3, r3, r4
  2e0e82:	4698      	mov	r8, r3
  2e0e84:	611b      	str	r3, [r3, #16]
  2e0e86:	4641      	mov	r1, r8
  2e0e88:	3310      	adds	r3, #16
  2e0e8a:	614b      	str	r3, [r1, #20]
  2e0e8c:	4640      	mov	r0, r8
  2e0e8e:	2110      	movs	r1, #16
  2e0e90:	f7a8 fe52 	bl	289b38 <_ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj>
  2e0e94:	4642      	mov	r2, r8
  2e0e96:	6913      	ldr	r3, [r2, #16]
  2e0e98:	701f      	strb	r7, [r3, #0]
  2e0e9a:	2301      	movs	r3, #1
  2e0e9c:	425b      	negs	r3, r3
  2e0e9e:	63e3      	str	r3, [r4, #60]
  2e0ea0:	65a3      	str	r3, [r4, #88]
  2e0ea2:	2360      	movs	r3, #96
  2e0ea4:	54e7      	strb	r7, [r4, r3]
  2e0ea6:	2361      	movs	r3, #97
  2e0ea8:	54e7      	strb	r7, [r4, r3]
  2e0eaa:	4ba3      	ldr	r3, [pc, #652]	(2e1138 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x31c>)
  2e0eac:	6467      	str	r7, [r4, #68]
  2e0eae:	64a7      	str	r7, [r4, #72]
  2e0eb0:	58eb      	ldr	r3, [r5, r3]
  2e0eb2:	64e7      	str	r7, [r4, #76]
  2e0eb4:	6527      	str	r7, [r4, #80]
  2e0eb6:	6567      	str	r7, [r4, #84]
  2e0eb8:	6727      	str	r7, [r4, #112]
  2e0eba:	6767      	str	r7, [r4, #116]
  2e0ebc:	6858      	ldr	r0, [r3, #4]
  2e0ebe:	689a      	ldr	r2, [r3, #8]
  2e0ec0:	9422      	str	r4, [sp, #136]
  2e0ec2:	4290      	cmp	r0, r2
  2e0ec4:	d100      	bne.n	2e0ec8 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0xac>
  2e0ec6:	e285      	b.n	2e13d4 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5b8>
  2e0ec8:	6004      	str	r4, [r0, #0]
  2e0eca:	685a      	ldr	r2, [r3, #4]
  2e0ecc:	3204      	adds	r2, #4
  2e0ece:	605a      	str	r2, [r3, #4]
  2e0ed0:	499a      	ldr	r1, [pc, #616]	(2e113c <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x320>)
  2e0ed2:	9805      	ldr	r0, [sp, #20]
  2e0ed4:	1869      	adds	r1, r5, r1
  2e0ed6:	f79e e89a 	blx	27f00c <_stack+0x1ff00c>
  2e0eda:	4999      	ldr	r1, [pc, #612]	(2e1140 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x324>)
  2e0edc:	1c07      	adds	r7, r0, #0
  2e0ede:	9805      	ldr	r0, [sp, #20]
  2e0ee0:	1869      	adds	r1, r5, r1
  2e0ee2:	f79e e894 	blx	27f00c <_stack+0x1ff00c>
  2e0ee6:	2189      	movs	r1, #137
  2e0ee8:	4a96      	ldr	r2, [pc, #600]	(2e1144 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x328>)
  2e0eea:	0109      	lsls	r1, r1, #4
  2e0eec:	2300      	movs	r3, #0
  2e0eee:	4469      	add	r1, sp
  2e0ef0:	600b      	str	r3, [r1, #0]
  2e0ef2:	4995      	ldr	r1, [pc, #596]	(2e1148 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x32c>)
  2e0ef4:	446a      	add	r2, sp
  2e0ef6:	6013      	str	r3, [r2, #0]
  2e0ef8:	4693      	mov	fp, r2
  2e0efa:	4a94      	ldr	r2, [pc, #592]	(2e114c <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x330>)
  2e0efc:	4469      	add	r1, sp
  2e0efe:	600b      	str	r3, [r1, #0]
  2e0f00:	4993      	ldr	r1, [pc, #588]	(2e1150 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x334>)
  2e0f02:	900a      	str	r0, [sp, #40]
  2e0f04:	446a      	add	r2, sp
  2e0f06:	1c38      	adds	r0, r7, #0
  2e0f08:	4f92      	ldr	r7, [pc, #584]	(2e1154 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x338>)
  2e0f0a:	6013      	str	r3, [r2, #0]
  2e0f0c:	1c22      	adds	r2, r4, #0
  2e0f0e:	465b      	mov	r3, fp
  2e0f10:	1869      	adds	r1, r5, r1
  2e0f12:	325c      	adds	r2, #92
  2e0f14:	f79d ec54 	blx	27e7c0 <_stack+0x1fe7c0>
  2e0f18:	446f      	add	r7, sp
  2e0f1a:	2280      	movs	r2, #128
  2e0f1c:	00d2      	lsls	r2, r2, #3
  2e0f1e:	1c38      	adds	r0, r7, #0
  2e0f20:	2100      	movs	r1, #0
  2e0f22:	f79d ed1a 	blx	27e958 <_stack+0x1fe958>
  2e0f26:	9609      	str	r6, [sp, #36]
  2e0f28:	2210      	movs	r2, #16
  2e0f2a:	6973      	ldr	r3, [r6, #20]
  2e0f2c:	1992      	adds	r2, r2, r6
  2e0f2e:	4691      	mov	r9, r2
  2e0f30:	1c32      	adds	r2, r6, #0
  2e0f32:	454b      	cmp	r3, r9
  2e0f34:	d000      	beq.n	2e0f38 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x11c>
  2e0f36:	6832      	ldr	r2, [r6, #0]
  2e0f38:	4987      	ldr	r1, [pc, #540]	(2e1158 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x33c>)
  2e0f3a:	9b05      	ldr	r3, [sp, #20]
  2e0f3c:	1c38      	adds	r0, r7, #0
  2e0f3e:	1869      	adds	r1, r5, r1
  2e0f40:	f79d efce 	blx	27eee0 <_stack+0x1feee0>
  2e0f44:	1c38      	adds	r0, r7, #0
  2e0f46:	f79d eaa4 	blx	27e490 <_stack+0x1fe490>
  2e0f4a:	1c39      	adds	r1, r7, #0
  2e0f4c:	183a      	adds	r2, r7, r0
  2e0f4e:	4650      	mov	r0, sl
  2e0f50:	f7a9 fd9c 	bl	28aa8c <_ZNSs9_M_assignEPKcS0_>
  2e0f54:	9b0a      	ldr	r3, [sp, #40]
  2e0f56:	2b00      	cmp	r3, #0
  2e0f58:	d100      	bne.n	2e0f5c <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x140>
  2e0f5a:	e221      	b.n	2e13a0 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x584>
  2e0f5c:	6973      	ldr	r3, [r6, #20]
  2e0f5e:	4599      	cmp	r9, r3
  2e0f60:	d001      	beq.n	2e0f66 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x14a>
  2e0f62:	6836      	ldr	r6, [r6, #0]
  2e0f64:	9609      	str	r6, [sp, #36]
  2e0f66:	497d      	ldr	r1, [pc, #500]	(2e115c <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x340>)
  2e0f68:	465a      	mov	r2, fp
  2e0f6a:	6de3      	ldr	r3, [r4, #92]
  2e0f6c:	1869      	adds	r1, r5, r1
  2e0f6e:	9200      	str	r2, [sp, #0]
  2e0f70:	1c38      	adds	r0, r7, #0
  2e0f72:	9a09      	ldr	r2, [sp, #36]
  2e0f74:	f79d efb4 	blx	27eee0 <_stack+0x1feee0>
  2e0f78:	1c38      	adds	r0, r7, #0
  2e0f7a:	f79d ea8a 	blx	27e490 <_stack+0x1fe490>
  2e0f7e:	1c39      	adds	r1, r7, #0
  2e0f80:	183a      	adds	r2, r7, r0
  2e0f82:	4640      	mov	r0, r8
  2e0f84:	f7a9 fd82 	bl	28aa8c <_ZNSs9_M_assignEPKcS0_>
  2e0f88:	69a3      	ldr	r3, [r4, #24]
  2e0f8a:	9907      	ldr	r1, [sp, #28]
  2e0f8c:	4657      	mov	r7, sl
  2e0f8e:	428b      	cmp	r3, r1
  2e0f90:	d000      	beq.n	2e0f94 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x178>
  2e0f92:	6867      	ldr	r7, [r4, #4]
  2e0f94:	4a72      	ldr	r2, [pc, #456]	(2e1160 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x344>)
  2e0f96:	46a8      	mov	r8, r5
  2e0f98:	2301      	movs	r3, #1
  2e0f9a:	4691      	mov	r9, r2
  2e0f9c:	44c8      	add	r8, r9
  2e0f9e:	22fa      	movs	r2, #250
  2e0fa0:	4641      	mov	r1, r8
  2e0fa2:	0052      	lsls	r2, r2, #1
  2e0fa4:	202c      	movs	r0, #44
  2e0fa6:	f7a0 fabb 	bl	281520 <_Z11CustomAllocjPKcii>
  2e0faa:	1c39      	adds	r1, r7, #0
  2e0fac:	1c06      	adds	r6, r0, #0
  2e0fae:	f11f feaf 	bl	400d10 <_ZN6glitch2io12CGlfReadFileC1EPKc>
  2e0fb2:	6026      	str	r6, [r4, #0]
  2e0fb4:	6833      	ldr	r3, [r6, #0]
  2e0fb6:	1c30      	adds	r0, r6, #0
  2e0fb8:	6bdb      	ldr	r3, [r3, #60]
  2e0fba:	4798      	blx	r3
  2e0fbc:	2800      	cmp	r0, #0
  2e0fbe:	d100      	bne.n	2e0fc2 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1a6>
  2e0fc0:	e145      	b.n	2e124e <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x432>
  2e0fc2:	6826      	ldr	r6, [r4, #0]
  2e0fc4:	4b67      	ldr	r3, [pc, #412]	(2e1164 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x348>)
  2e0fc6:	58eb      	ldr	r3, [r5, r3]
  2e0fc8:	781b      	ldrb	r3, [r3, #0]
  2e0fca:	2b00      	cmp	r3, #0
  2e0fcc:	d000      	beq.n	2e0fd0 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1b4>
  2e0fce:	e171      	b.n	2e12b4 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x498>
  2e0fd0:	4b65      	ldr	r3, [pc, #404]	(2e1168 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x34c>)
  2e0fd2:	58eb      	ldr	r3, [r5, r3]
  2e0fd4:	781b      	ldrb	r3, [r3, #0]
  2e0fd6:	2b00      	cmp	r3, #0
  2e0fd8:	d000      	beq.n	2e0fdc <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1c0>
  2e0fda:	e06d      	b.n	2e10b8 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x29c>
  2e0fdc:	6833      	ldr	r3, [r6, #0]
  2e0fde:	1c30      	adds	r0, r6, #0
  2e0fe0:	6bdb      	ldr	r3, [r3, #60]
  2e0fe2:	4798      	blx	r3
  2e0fe4:	2800      	cmp	r0, #0
  2e0fe6:	d000      	beq.n	2e0fea <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1ce>
  2e0fe8:	e1e1      	b.n	2e13ae <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x592>
  2e0fea:	2380      	movs	r3, #128
  2e0fec:	ae0d      	add	r6, sp, #52
  2e0fee:	00db      	lsls	r3, r3, #3
  2e0ff0:	81b3      	strh	r3, [r6, #12]
  2e0ff2:	66a3      	str	r3, [r4, #104]
  2e0ff4:	89f3      	ldrh	r3, [r6, #14]
  2e0ff6:	220d      	movs	r2, #13
  2e0ff8:	6662      	str	r2, [r4, #100]
  2e0ffa:	66e3      	str	r3, [r4, #108]
  2e0ffc:	89b2      	ldrh	r2, [r6, #12]
  2e0ffe:	af1a      	add	r7, sp, #104
  2e1000:	607b      	str	r3, [r7, #4]
  2e1002:	464b      	mov	r3, r9
  2e1004:	18e9      	adds	r1, r5, r3
  2e1006:	921a      	str	r2, [sp, #104]
  2e1008:	2301      	movs	r3, #1
  2e100a:	4a58      	ldr	r2, [pc, #352]	(2e116c <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x350>)
  2e100c:	202c      	movs	r0, #44
  2e100e:	f7a0 fa87 	bl	281520 <_Z11CustomAllocjPKcii>
  2e1012:	2201      	movs	r2, #1
  2e1014:	2300      	movs	r3, #0
  2e1016:	9202      	str	r2, [sp, #8]
  2e1018:	6e61      	ldr	r1, [r4, #100]
  2e101a:	1c3a      	adds	r2, r7, #0
  2e101c:	1c06      	adds	r6, r0, #0
  2e101e:	9300      	str	r3, [sp, #0]
  2e1020:	9301      	str	r3, [sp, #4]
  2e1022:	9303      	str	r3, [sp, #12]
  2e1024:	f176 fc5a 	bl	4578dc <_ZN6glitch5video6CImageC1ENS0_14E_PIXEL_FORMATERKNS_4core11dimension2dIiEEPvjjbb>
  2e1028:	9621      	str	r6, [sp, #132]
  2e102a:	2e00      	cmp	r6, #0
  2e102c:	d002      	beq.n	2e1034 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x218>
  2e102e:	6873      	ldr	r3, [r6, #4]
  2e1030:	3301      	adds	r3, #1
  2e1032:	6073      	str	r3, [r6, #4]
  2e1034:	2301      	movs	r3, #1
  2e1036:	9300      	str	r3, [sp, #0]
  2e1038:	a820      	add	r0, sp, #128
  2e103a:	9906      	ldr	r1, [sp, #24]
  2e103c:	9a05      	ldr	r2, [sp, #20]
  2e103e:	ab21      	add	r3, sp, #132
  2e1040:	f167 fb52 	bl	4486e8 <_ZN6glitch5video15CTextureManager10addTextureEPKcRKN5boost13intrusive_ptrINS0_6CImageEEEb>
  2e1044:	9820      	ldr	r0, [sp, #128]
  2e1046:	6460      	str	r0, [r4, #68]
  2e1048:	2800      	cmp	r0, #0
  2e104a:	d001      	beq.n	2e1050 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x234>
  2e104c:	f7a1 f84e 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e1050:	9821      	ldr	r0, [sp, #132]
  2e1052:	2800      	cmp	r0, #0
  2e1054:	d001      	beq.n	2e105a <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x23e>
  2e1056:	f7a1 f849 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e105a:	4b45      	ldr	r3, [pc, #276]	(2e1170 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x354>)
  2e105c:	6c66      	ldr	r6, [r4, #68]
  2e105e:	58eb      	ldr	r3, [r5, r3]
  2e1060:	6cf1      	ldr	r1, [r6, #76]
  2e1062:	681f      	ldr	r7, [r3, #0]
  2e1064:	1c38      	adds	r0, r7, #0
  2e1066:	f79d ea8c 	blx	27e580 <_stack+0x1fe580>
  2e106a:	2800      	cmp	r0, #0
  2e106c:	d107      	bne.n	2e107e <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x262>
  2e106e:	64f7      	str	r7, [r6, #76]
  2e1070:	2244      	movs	r2, #68
  2e1072:	5ab1      	ldrh	r1, [r6, r2]
  2e1074:	2380      	movs	r3, #128
  2e1076:	005b      	lsls	r3, r3, #1
  2e1078:	430b      	orrs	r3, r1
  2e107a:	52b3      	strh	r3, [r6, r2]
  2e107c:	6c66      	ldr	r6, [r4, #68]
  2e107e:	2340      	movs	r3, #64
  2e1080:	5af1      	ldrh	r1, [r6, r3]
  2e1082:	9a05      	ldr	r2, [sp, #20]
  2e1084:	9806      	ldr	r0, [sp, #24]
  2e1086:	f7fe fd61 	bl	2dfb4c <_ZN6glitch5video15CTextureManager18setTextureFileNameEtPKc>
  2e108a:	6820      	ldr	r0, [r4, #0]
  2e108c:	f7a1 f82e 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e1090:	9908      	ldr	r1, [sp, #32]
  2e1092:	2300      	movs	r3, #0
  2e1094:	6023      	str	r3, [r4, #0]
  2e1096:	586b      	ldr	r3, [r5, r1]
  2e1098:	4926      	ldr	r1, [pc, #152]	(2e1134 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x318>)
  2e109a:	1c20      	adds	r0, r4, #0
  2e109c:	4469      	add	r1, sp
  2e109e:	680a      	ldr	r2, [r1, #0]
  2e10a0:	681b      	ldr	r3, [r3, #0]
  2e10a2:	429a      	cmp	r2, r3
  2e10a4:	d000      	beq.n	2e10a8 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x28c>
  2e10a6:	e19f      	b.n	2e13e8 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5cc>
  2e10a8:	4b32      	ldr	r3, [pc, #200]	(2e1174 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x358>)
  2e10aa:	449d      	add	sp, r3
  2e10ac:	bc3c      	pop	{r2, r3, r4, r5}
  2e10ae:	4690      	mov	r8, r2
  2e10b0:	4699      	mov	r9, r3
  2e10b2:	46a2      	mov	sl, r4
  2e10b4:	46ab      	mov	fp, r5
  2e10b6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e10b8:	6833      	ldr	r3, [r6, #0]
  2e10ba:	af0d      	add	r7, sp, #52
  2e10bc:	1c30      	adds	r0, r6, #0
  2e10be:	68db      	ldr	r3, [r3, #12]
  2e10c0:	1c39      	adds	r1, r7, #0
  2e10c2:	2202      	movs	r2, #2
  2e10c4:	4798      	blx	r3
  2e10c6:	6820      	ldr	r0, [r4, #0]
  2e10c8:	1c39      	adds	r1, r7, #0
  2e10ca:	2202      	movs	r2, #2
  2e10cc:	6803      	ldr	r3, [r0, #0]
  2e10ce:	68db      	ldr	r3, [r3, #12]
  2e10d0:	4798      	blx	r3
  2e10d2:	6820      	ldr	r0, [r4, #0]
  2e10d4:	1c39      	adds	r1, r7, #0
  2e10d6:	2202      	movs	r2, #2
  2e10d8:	6803      	ldr	r3, [r0, #0]
  2e10da:	68db      	ldr	r3, [r3, #12]
  2e10dc:	4798      	blx	r3
  2e10de:	787e      	ldrb	r6, [r7, #1]
  2e10e0:	783b      	ldrb	r3, [r7, #0]
  2e10e2:	6820      	ldr	r0, [r4, #0]
  2e10e4:	0236      	lsls	r6, r6, #8
  2e10e6:	431e      	orrs	r6, r3
  2e10e8:	6803      	ldr	r3, [r0, #0]
  2e10ea:	1c39      	adds	r1, r7, #0
  2e10ec:	2202      	movs	r2, #2
  2e10ee:	68db      	ldr	r3, [r3, #12]
  2e10f0:	4798      	blx	r3
  2e10f2:	6820      	ldr	r0, [r4, #0]
  2e10f4:	1c39      	adds	r1, r7, #0
  2e10f6:	2204      	movs	r2, #4
  2e10f8:	6803      	ldr	r3, [r0, #0]
  2e10fa:	68db      	ldr	r3, [r3, #12]
  2e10fc:	4798      	blx	r3
  2e10fe:	4b1e      	ldr	r3, [pc, #120]	(2e1178 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x35c>)
  2e1100:	2027      	movs	r0, #39
  2e1102:	18f6      	adds	r6, r6, r3
  2e1104:	0436      	lsls	r6, r6, #16
  2e1106:	0c36      	lsrs	r6, r6, #16
  2e1108:	2e01      	cmp	r6, #1
  2e110a:	d800      	bhi.n	2e110e <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x2f2>
  2e110c:	e15c      	b.n	2e13c8 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5ac>
  2e110e:	2700      	movs	r7, #0
  2e1110:	1c2b      	adds	r3, r5, #0
  2e1112:	6660      	str	r0, [r4, #100]
  2e1114:	2600      	movs	r6, #0
  2e1116:	46ba      	mov	sl, r7
  2e1118:	1c3d      	adds	r5, r7, #0
  2e111a:	4698      	mov	r8, r3
  2e111c:	e037      	b.n	2e118e <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x372>
  2e111e:	46c0      	nop			(mov r8, r8)
  2e1120:	fffff75c 	.word	0xfffff75c
  2e1124:	000008c8 	.word	0x000008c8
  2e1128:	000008cc 	.word	0x000008cc
  2e112c:	00392d3a 	.word	0x00392d3a
  2e1130:	00002ec8 	.word	0x00002ec8
  2e1134:	0000089c 	.word	0x0000089c
  2e1138:	0000206c 	.word	0x0000206c
  2e113c:	fff474c4 	.word	0xfff474c4
  2e1140:	fff47abc 	.word	0xfff47abc
  2e1144:	0000088c 	.word	0x0000088c
  2e1148:	00000898 	.word	0x00000898
  2e114c:	00000894 	.word	0x00000894
  2e1150:	fff47ac4 	.word	0xfff47ac4
  2e1154:	0000048c 	.word	0x0000048c
  2e1158:	fff47ad4 	.word	0xfff47ad4
  2e115c:	fff47adc 	.word	0xfff47adc
  2e1160:	fff47a24 	.word	0xfff47a24
  2e1164:	00001eec 	.word	0x00001eec
  2e1168:	00001d28 	.word	0x00001d28
  2e116c:	000002d5 	.word	0x000002d5
  2e1170:	00000c38 	.word	0x00000c38
  2e1174:	000008a4 	.word	0x000008a4
  2e1178:	0000736e 	.word	0x0000736e
  2e117c:	183f      	adds	r7, r7, r0
  2e117e:	f7fe fbc5 	bl	2df90c <_Z10UseMipMapsv>
  2e1182:	2800      	cmp	r0, #0
  2e1184:	d012      	beq.n	2e11ac <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x390>
  2e1186:	3601      	adds	r6, #1
  2e1188:	2e0b      	cmp	r6, #11
  2e118a:	d00f      	beq.n	2e11ac <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x390>
  2e118c:	6e60      	ldr	r0, [r4, #100]
  2e118e:	4651      	mov	r1, sl
  2e1190:	9100      	str	r1, [sp, #0]
  2e1192:	2180      	movs	r1, #128
  2e1194:	0633      	lsls	r3, r6, #24
  2e1196:	00c9      	lsls	r1, r1, #3
  2e1198:	0e1b      	lsrs	r3, r3, #24
  2e119a:	1c0a      	adds	r2, r1, #0
  2e119c:	f167 fe96 	bl	448ecc <_ZN6glitch5video12pixel_format24computeMipmapSizeInBytesENS0_14E_PIXEL_FORMATEjjhb>
  2e11a0:	2e01      	cmp	r6, #1
  2e11a2:	dceb      	bgt.n	2e117c <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x360>
  2e11a4:	3601      	adds	r6, #1
  2e11a6:	182d      	adds	r5, r5, r0
  2e11a8:	2e0b      	cmp	r6, #11
  2e11aa:	d1ef      	bne.n	2e118c <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x370>
  2e11ac:	4e8f      	ldr	r6, [pc, #572]	(2e13ec <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d0>)
  2e11ae:	4643      	mov	r3, r8
  2e11b0:	46a8      	mov	r8, r5
  2e11b2:	1c1d      	adds	r5, r3, #0
  2e11b4:	599b      	ldr	r3, [r3, r6]
  2e11b6:	6818      	ldr	r0, [r3, #0]
  2e11b8:	2800      	cmp	r0, #0
  2e11ba:	d100      	bne.n	2e11be <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x3a2>
  2e11bc:	e10e      	b.n	2e13dc <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5c0>
  2e11be:	4b8c      	ldr	r3, [pc, #560]	(2e13f0 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d4>)
  2e11c0:	469a      	mov	sl, r3
  2e11c2:	58eb      	ldr	r3, [r5, r3]
  2e11c4:	681b      	ldr	r3, [r3, #0]
  2e11c6:	429f      	cmp	r7, r3
  2e11c8:	d911      	bls.n	2e11ee <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x3d2>
  2e11ca:	f7a0 f925 	bl	281418 <_ZdaPv>
  2e11ce:	59a9      	ldr	r1, [r5, r6]
  2e11d0:	2300      	movs	r3, #0
  2e11d2:	464a      	mov	r2, r9
  2e11d4:	600b      	str	r3, [r1, #0]
  2e11d6:	468b      	mov	fp, r1
  2e11d8:	2302      	movs	r3, #2
  2e11da:	18a9      	adds	r1, r5, r2
  2e11dc:	1c38      	adds	r0, r7, #0
  2e11de:	4a85      	ldr	r2, [pc, #532]	(2e13f4 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d8>)
  2e11e0:	f7a0 f99e 	bl	281520 <_Z11CustomAllocjPKcii>
  2e11e4:	465b      	mov	r3, fp
  2e11e6:	4651      	mov	r1, sl
  2e11e8:	6018      	str	r0, [r3, #0]
  2e11ea:	586b      	ldr	r3, [r5, r1]
  2e11ec:	601f      	str	r7, [r3, #0]
  2e11ee:	6820      	ldr	r0, [r4, #0]
  2e11f0:	4641      	mov	r1, r8
  2e11f2:	2201      	movs	r2, #1
  2e11f4:	6803      	ldr	r3, [r0, #0]
  2e11f6:	699b      	ldr	r3, [r3, #24]
  2e11f8:	4798      	blx	r3
  2e11fa:	6820      	ldr	r0, [r4, #0]
  2e11fc:	59ae      	ldr	r6, [r5, r6]
  2e11fe:	1c3a      	adds	r2, r7, #0
  2e1200:	6803      	ldr	r3, [r0, #0]
  2e1202:	6831      	ldr	r1, [r6, #0]
  2e1204:	46b0      	mov	r8, r6
  2e1206:	68db      	ldr	r3, [r3, #12]
  2e1208:	4798      	blx	r3
  2e120a:	f7fe fb7f 	bl	2df90c <_Z10UseMipMapsv>
  2e120e:	1e43      	subs	r3, r0, #1
  2e1210:	4198      	sbcs	r0, r3
  2e1212:	2380      	movs	r3, #128
  2e1214:	aa1c      	add	r2, sp, #112
  2e1216:	005b      	lsls	r3, r3, #1
  2e1218:	6053      	str	r3, [r2, #4]
  2e121a:	4692      	mov	sl, r2
  2e121c:	4a76      	ldr	r2, [pc, #472]	(2e13f8 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5dc>)
  2e121e:	00c0      	lsls	r0, r0, #3
  2e1220:	931c      	str	r3, [sp, #112]
  2e1222:	464b      	mov	r3, r9
  2e1224:	4683      	mov	fp, r0
  2e1226:	18e9      	adds	r1, r5, r3
  2e1228:	202c      	movs	r0, #44
  2e122a:	2301      	movs	r3, #1
  2e122c:	f7a0 f978 	bl	281520 <_Z11CustomAllocjPKcii>
  2e1230:	4642      	mov	r2, r8
  2e1232:	6813      	ldr	r3, [r2, #0]
  2e1234:	465a      	mov	r2, fp
  2e1236:	9201      	str	r2, [sp, #4]
  2e1238:	2201      	movs	r2, #1
  2e123a:	9202      	str	r2, [sp, #8]
  2e123c:	2200      	movs	r2, #0
  2e123e:	9203      	str	r2, [sp, #12]
  2e1240:	6e61      	ldr	r1, [r4, #100]
  2e1242:	4652      	mov	r2, sl
  2e1244:	1c06      	adds	r6, r0, #0
  2e1246:	9700      	str	r7, [sp, #0]
  2e1248:	f176 fb48 	bl	4578dc <_ZN6glitch5video6CImageC1ENS0_14E_PIXEL_FORMATERKNS_4core11dimension2dIiEEPvjjbb>
  2e124c:	e6ec      	b.n	2e1028 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x20c>
  2e124e:	6820      	ldr	r0, [r4, #0]
  2e1250:	f7a0 ff4c 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e1254:	22fd      	movs	r2, #253
  2e1256:	2301      	movs	r3, #1
  2e1258:	4641      	mov	r1, r8
  2e125a:	0052      	lsls	r2, r2, #1
  2e125c:	202c      	movs	r0, #44
  2e125e:	f7a0 f95f 	bl	281520 <_Z11CustomAllocjPKcii>
  2e1262:	9a0b      	ldr	r2, [sp, #44]
  2e1264:	1c06      	adds	r6, r0, #0
  2e1266:	6891      	ldr	r1, [r2, #8]
  2e1268:	f11f fd52 	bl	400d10 <_ZN6glitch2io12CGlfReadFileC1EPKc>
  2e126c:	6026      	str	r6, [r4, #0]
  2e126e:	6833      	ldr	r3, [r6, #0]
  2e1270:	1c30      	adds	r0, r6, #0
  2e1272:	6bdb      	ldr	r3, [r3, #60]
  2e1274:	4798      	blx	r3
  2e1276:	2800      	cmp	r0, #0
  2e1278:	d000      	beq.n	2e127c <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x460>
  2e127a:	e6a2      	b.n	2e0fc2 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1a6>
  2e127c:	6820      	ldr	r0, [r4, #0]
  2e127e:	f7a0 ff35 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e1282:	990b      	ldr	r1, [sp, #44]
  2e1284:	4b5d      	ldr	r3, [pc, #372]	(2e13fc <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5e0>)
  2e1286:	af23      	add	r7, sp, #140
  2e1288:	688a      	ldr	r2, [r1, #8]
  2e128a:	2180      	movs	r1, #128
  2e128c:	18eb      	adds	r3, r5, r3
  2e128e:	9200      	str	r2, [sp, #0]
  2e1290:	1c38      	adds	r0, r7, #0
  2e1292:	00c9      	lsls	r1, r1, #3
  2e1294:	2202      	movs	r2, #2
  2e1296:	f232 fec5 	bl	514024 <_ZN3glf9VJoinPathEPcjjz>
  2e129a:	2280      	movs	r2, #128
  2e129c:	4641      	mov	r1, r8
  2e129e:	0092      	lsls	r2, r2, #2
  2e12a0:	2301      	movs	r3, #1
  2e12a2:	202c      	movs	r0, #44
  2e12a4:	f7a0 f93c 	bl	281520 <_Z11CustomAllocjPKcii>
  2e12a8:	1c39      	adds	r1, r7, #0
  2e12aa:	1c06      	adds	r6, r0, #0
  2e12ac:	f11f fd30 	bl	400d10 <_ZN6glitch2io12CGlfReadFileC1EPKc>
  2e12b0:	6026      	str	r6, [r4, #0]
  2e12b2:	e687      	b.n	2e0fc4 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1a8>
  2e12b4:	6833      	ldr	r3, [r6, #0]
  2e12b6:	af0d      	add	r7, sp, #52
  2e12b8:	2234      	movs	r2, #52
  2e12ba:	68db      	ldr	r3, [r3, #12]
  2e12bc:	1c30      	adds	r0, r6, #0
  2e12be:	1c39      	adds	r1, r7, #0
  2e12c0:	4798      	blx	r3
  2e12c2:	68bb      	ldr	r3, [r7, #8]
  2e12c4:	66a3      	str	r3, [r4, #104]
  2e12c6:	687b      	ldr	r3, [r7, #4]
  2e12c8:	66e3      	str	r3, [r4, #108]
  2e12ca:	7c3b      	ldrb	r3, [r7, #16]
  2e12cc:	693a      	ldr	r2, [r7, #16]
  2e12ce:	2b18      	cmp	r3, #24
  2e12d0:	d076      	beq.n	2e13c0 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5a4>
  2e12d2:	2027      	movs	r0, #39
  2e12d4:	2b19      	cmp	r3, #25
  2e12d6:	d05f      	beq.n	2e1398 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x57c>
  2e12d8:	2700      	movs	r7, #0
  2e12da:	1c2b      	adds	r3, r5, #0
  2e12dc:	6660      	str	r0, [r4, #100]
  2e12de:	2600      	movs	r6, #0
  2e12e0:	46ba      	mov	sl, r7
  2e12e2:	1c3d      	adds	r5, r7, #0
  2e12e4:	4698      	mov	r8, r3
  2e12e6:	e008      	b.n	2e12fa <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4de>
  2e12e8:	183f      	adds	r7, r7, r0
  2e12ea:	f7fe fb0f 	bl	2df90c <_Z10UseMipMapsv>
  2e12ee:	2800      	cmp	r0, #0
  2e12f0:	d012      	beq.n	2e1318 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4fc>
  2e12f2:	3601      	adds	r6, #1
  2e12f4:	2e0b      	cmp	r6, #11
  2e12f6:	d00f      	beq.n	2e1318 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4fc>
  2e12f8:	6e60      	ldr	r0, [r4, #100]
  2e12fa:	2180      	movs	r1, #128
  2e12fc:	4652      	mov	r2, sl
  2e12fe:	0633      	lsls	r3, r6, #24
  2e1300:	00c9      	lsls	r1, r1, #3
  2e1302:	9200      	str	r2, [sp, #0]
  2e1304:	0e1b      	lsrs	r3, r3, #24
  2e1306:	1c0a      	adds	r2, r1, #0
  2e1308:	f167 fde0 	bl	448ecc <_ZN6glitch5video12pixel_format24computeMipmapSizeInBytesENS0_14E_PIXEL_FORMATEjjhb>
  2e130c:	2e01      	cmp	r6, #1
  2e130e:	dceb      	bgt.n	2e12e8 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4cc>
  2e1310:	3601      	adds	r6, #1
  2e1312:	182d      	adds	r5, r5, r0
  2e1314:	2e0b      	cmp	r6, #11
  2e1316:	d1ef      	bne.n	2e12f8 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4dc>
  2e1318:	4e34      	ldr	r6, [pc, #208]	(2e13ec <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d0>)
  2e131a:	4643      	mov	r3, r8
  2e131c:	46a8      	mov	r8, r5
  2e131e:	1c1d      	adds	r5, r3, #0
  2e1320:	599b      	ldr	r3, [r3, r6]
  2e1322:	6818      	ldr	r0, [r3, #0]
  2e1324:	2800      	cmp	r0, #0
  2e1326:	d05c      	beq.n	2e13e2 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5c6>
  2e1328:	4931      	ldr	r1, [pc, #196]	(2e13f0 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d4>)
  2e132a:	586b      	ldr	r3, [r5, r1]
  2e132c:	468a      	mov	sl, r1
  2e132e:	681b      	ldr	r3, [r3, #0]
  2e1330:	429f      	cmp	r7, r3
  2e1332:	d911      	bls.n	2e1358 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x53c>
  2e1334:	f7a0 f870 	bl	281418 <_ZdaPv>
  2e1338:	59aa      	ldr	r2, [r5, r6]
  2e133a:	2300      	movs	r3, #0
  2e133c:	1c38      	adds	r0, r7, #0
  2e133e:	6013      	str	r3, [r2, #0]
  2e1340:	464b      	mov	r3, r9
  2e1342:	18e9      	adds	r1, r5, r3
  2e1344:	4693      	mov	fp, r2
  2e1346:	2302      	movs	r3, #2
  2e1348:	4a2d      	ldr	r2, [pc, #180]	(2e1400 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5e4>)
  2e134a:	f7a0 f8e9 	bl	281520 <_Z11CustomAllocjPKcii>
  2e134e:	4652      	mov	r2, sl
  2e1350:	58ab      	ldr	r3, [r5, r2]
  2e1352:	4659      	mov	r1, fp
  2e1354:	6008      	str	r0, [r1, #0]
  2e1356:	601f      	str	r7, [r3, #0]
  2e1358:	6820      	ldr	r0, [r4, #0]
  2e135a:	4641      	mov	r1, r8
  2e135c:	2201      	movs	r2, #1
  2e135e:	6803      	ldr	r3, [r0, #0]
  2e1360:	699b      	ldr	r3, [r3, #24]
  2e1362:	4798      	blx	r3
  2e1364:	6820      	ldr	r0, [r4, #0]
  2e1366:	59ae      	ldr	r6, [r5, r6]
  2e1368:	1c3a      	adds	r2, r7, #0
  2e136a:	6803      	ldr	r3, [r0, #0]
  2e136c:	6831      	ldr	r1, [r6, #0]
  2e136e:	46b0      	mov	r8, r6
  2e1370:	68db      	ldr	r3, [r3, #12]
  2e1372:	4798      	blx	r3
  2e1374:	f7fe faca 	bl	2df90c <_Z10UseMipMapsv>
  2e1378:	1e43      	subs	r3, r0, #1
  2e137a:	4198      	sbcs	r0, r3
  2e137c:	ab1e      	add	r3, sp, #120
  2e137e:	469a      	mov	sl, r3
  2e1380:	2380      	movs	r3, #128
  2e1382:	00c0      	lsls	r0, r0, #3
  2e1384:	005b      	lsls	r3, r3, #1
  2e1386:	4651      	mov	r1, sl
  2e1388:	464a      	mov	r2, r9
  2e138a:	4683      	mov	fp, r0
  2e138c:	604b      	str	r3, [r1, #4]
  2e138e:	931e      	str	r3, [sp, #120]
  2e1390:	18a9      	adds	r1, r5, r2
  2e1392:	202c      	movs	r0, #44
  2e1394:	4a1b      	ldr	r2, [pc, #108]	(2e1404 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5e8>)
  2e1396:	e748      	b.n	2e122a <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x40e>
  2e1398:	0410      	lsls	r0, r2, #16
  2e139a:	0fc0      	lsrs	r0, r0, #31
  2e139c:	301a      	adds	r0, #26
  2e139e:	e79b      	b.n	2e12d8 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4bc>
  2e13a0:	6973      	ldr	r3, [r6, #20]
  2e13a2:	4599      	cmp	r9, r3
  2e13a4:	d001      	beq.n	2e13aa <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x58e>
  2e13a6:	6836      	ldr	r6, [r6, #0]
  2e13a8:	9609      	str	r6, [sp, #36]
  2e13aa:	4917      	ldr	r1, [pc, #92]	(2e1408 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5ec>)
  2e13ac:	e5dc      	b.n	2e0f68 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x14c>
  2e13ae:	6820      	ldr	r0, [r4, #0]
  2e13b0:	ae0d      	add	r6, sp, #52
  2e13b2:	1c31      	adds	r1, r6, #0
  2e13b4:	6803      	ldr	r3, [r0, #0]
  2e13b6:	2212      	movs	r2, #18
  2e13b8:	68db      	ldr	r3, [r3, #12]
  2e13ba:	4798      	blx	r3
  2e13bc:	89b3      	ldrh	r3, [r6, #12]
  2e13be:	e618      	b.n	2e0ff2 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1d6>
  2e13c0:	0410      	lsls	r0, r2, #16
  2e13c2:	0fc0      	lsrs	r0, r0, #31
  2e13c4:	3018      	adds	r0, #24
  2e13c6:	e787      	b.n	2e12d8 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4bc>
  2e13c8:	4b10      	ldr	r3, [pc, #64]	(2e140c <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5f0>)
  2e13ca:	00b6      	lsls	r6, r6, #2
  2e13cc:	18eb      	adds	r3, r5, r3
  2e13ce:	199e      	adds	r6, r3, r6
  2e13d0:	68b0      	ldr	r0, [r6, #8]
  2e13d2:	e69c      	b.n	2e110e <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x2f2>
  2e13d4:	a922      	add	r1, sp, #136
  2e13d6:	f7ff f83f 	bl	2e0458 <_ZNSt6vectorIP14CStreamTextureSaIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2e13da:	e579      	b.n	2e0ed0 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0xb4>
  2e13dc:	4a04      	ldr	r2, [pc, #16]	(2e13f0 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d4>)
  2e13de:	4692      	mov	sl, r2
  2e13e0:	e6f5      	b.n	2e11ce <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x3b2>
  2e13e2:	4b03      	ldr	r3, [pc, #12]	(2e13f0 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d4>)
  2e13e4:	469a      	mov	sl, r3
  2e13e6:	e7a7      	b.n	2e1338 <_ZN14CStreamTextureC2EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x51c>
  2e13e8:	f79d ea32 	blx	27e850 <_stack+0x1fe850>
  2e13ec:	00003410 	.word	0x00003410
  2e13f0:	00003604 	.word	0x00003604
  2e13f4:	000002ae 	.word	0x000002ae
  2e13f8:	000002b7 	.word	0x000002b7
  2e13fc:	fff47b00 	.word	0xfff47b00
  2e1400:	0000024a 	.word	0x0000024a
  2e1404:	00000253 	.word	0x00000253
  2e1408:	fff47af0 	.word	0xfff47af0
  2e140c:	fff47a14 	.word	0xfff47a14
