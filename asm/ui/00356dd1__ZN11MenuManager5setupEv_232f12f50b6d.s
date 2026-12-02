/* _ZN11MenuManager5setupEv
 * MenuManager::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59402
 * Address: 0x00356dd1  Size: 0xb68
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59402
 * Status: analysis listing
 */

00356dd0 <_ZN11MenuManager5setupEv>:
  356dd0:	b5f0      	push	{r4, r5, r6, r7, lr}
  356dd2:	465f      	mov	r7, fp
  356dd4:	4656      	mov	r6, sl
  356dd6:	464d      	mov	r5, r9
  356dd8:	4644      	mov	r4, r8
  356dda:	b4f0      	push	{r4, r5, r6, r7}
  356ddc:	49f2      	ldr	r1, [pc, #968]	(3571a8 <_ZN11MenuManager5setupEv+0x3d8>)
  356dde:	4af3      	ldr	r2, [pc, #972]	(3571ac <_ZN11MenuManager5setupEv+0x3dc>)
  356de0:	4cf3      	ldr	r4, [pc, #972]	(3571b0 <_ZN11MenuManager5setupEv+0x3e0>)
  356de2:	4688      	mov	r8, r1
  356de4:	44f8      	add	r8, pc
  356de6:	4641      	mov	r1, r8
  356de8:	588b      	ldr	r3, [r1, r2]
  356dea:	44a5      	add	sp, r4
  356dec:	9203      	str	r2, [sp, #12]
  356dee:	4af1      	ldr	r2, [pc, #964]	(3571b4 <_ZN11MenuManager5setupEv+0x3e4>)
  356df0:	681b      	ldr	r3, [r3, #0]
  356df2:	49f1      	ldr	r1, [pc, #964]	(3571b8 <_ZN11MenuManager5setupEv+0x3e8>)
  356df4:	446a      	add	r2, sp
  356df6:	6013      	str	r3, [r2, #0]
  356df8:	4bf0      	ldr	r3, [pc, #960]	(3571bc <_ZN11MenuManager5setupEv+0x3ec>)
  356dfa:	4441      	add	r1, r8
  356dfc:	2201      	movs	r2, #1
  356dfe:	446b      	add	r3, sp
  356e00:	1c04      	adds	r4, r0, #0
  356e02:	1c18      	adds	r0, r3, #0
  356e04:	9302      	str	r3, [sp, #8]
  356e06:	f013 f875 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  356e0a:	a911      	add	r1, sp, #68
  356e0c:	2200      	movs	r2, #0
  356e0e:	468a      	mov	sl, r1
  356e10:	1c08      	adds	r0, r1, #0
  356e12:	9902      	ldr	r1, [sp, #8]
  356e14:	f012 fd9a 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  356e18:	4650      	mov	r0, sl
  356e1a:	f012 fc23 	bl	369664 <_ZN10DataStream7ReadIntEv>
  356e1e:	4ae8      	ldr	r2, [pc, #928]	(3571c0 <_ZN11MenuManager5setupEv+0x3f0>)
  356e20:	4643      	mov	r3, r8
  356e22:	4691      	mov	r9, r2
  356e24:	444b      	add	r3, r9
  356e26:	681d      	ldr	r5, [r3, #0]
  356e28:	6028      	str	r0, [r5, #0]
  356e2a:	2800      	cmp	r0, #0
  356e2c:	dc01      	bgt.n	356e32 <_ZN11MenuManager5setupEv+0x62>
  356e2e:	f000 fd52 	bl	3578d6 <_ZN11MenuManager5setupEv+0xb06>
  356e32:	4ae4      	ldr	r2, [pc, #912]	(3571c4 <_ZN11MenuManager5setupEv+0x3f4>)
  356e34:	3001      	adds	r0, #1
  356e36:	2302      	movs	r3, #2
  356e38:	1c17      	adds	r7, r2, #0
  356e3a:	4447      	add	r7, r8
  356e3c:	9201      	str	r2, [sp, #4]
  356e3e:	1c39      	adds	r1, r7, #0
  356e40:	4ae1      	ldr	r2, [pc, #900]	(3571c8 <_ZN11MenuManager5setupEv+0x3f8>)
  356e42:	0080      	lsls	r0, r0, #2
  356e44:	f72a fb6c 	bl	281520 <_Z11CustomAllocjPKcii>
  356e48:	49e0      	ldr	r1, [pc, #896]	(3571cc <_ZN11MenuManager5setupEv+0x3fc>)
  356e4a:	4642      	mov	r2, r8
  356e4c:	468b      	mov	fp, r1
  356e4e:	445a      	add	r2, fp
  356e50:	6813      	ldr	r3, [r2, #0]
  356e52:	682a      	ldr	r2, [r5, #0]
  356e54:	2100      	movs	r1, #0
  356e56:	6018      	str	r0, [r3, #0]
  356e58:	3201      	adds	r2, #1
  356e5a:	0092      	lsls	r2, r2, #2
  356e5c:	f727 ed7c 	blx	27e958 <_stack+0x1fe958>
  356e60:	682b      	ldr	r3, [r5, #0]
  356e62:	2b00      	cmp	r3, #0
  356e64:	dd1f      	ble.n	356ea6 <_ZN11MenuManager5setupEv+0xd6>
  356e66:	9700      	str	r7, [sp, #0]
  356e68:	4645      	mov	r5, r8
  356e6a:	2600      	movs	r6, #0
  356e6c:	2700      	movs	r7, #0
  356e6e:	46a0      	mov	r8, r4
  356e70:	4ad7      	ldr	r2, [pc, #860]	(3571d0 <_ZN11MenuManager5setupEv+0x400>)
  356e72:	2301      	movs	r3, #1
  356e74:	9900      	ldr	r1, [sp, #0]
  356e76:	2010      	movs	r0, #16
  356e78:	f72a fb52 	bl	281520 <_Z11CustomAllocjPKcii>
  356e7c:	4651      	mov	r1, sl
  356e7e:	6007      	str	r7, [r0, #0]
  356e80:	6047      	str	r7, [r0, #4]
  356e82:	6087      	str	r7, [r0, #8]
  356e84:	60c7      	str	r7, [r0, #12]
  356e86:	1c04      	adds	r4, r0, #0
  356e88:	f7ff f926 	bl	3560d8 <_ZN7Structs9CarRental4ReadER10DataStream>
  356e8c:	4659      	mov	r1, fp
  356e8e:	586b      	ldr	r3, [r5, r1]
  356e90:	00b2      	lsls	r2, r6, #2
  356e92:	3601      	adds	r6, #1
  356e94:	681b      	ldr	r3, [r3, #0]
  356e96:	50d4      	str	r4, [r2, r3]
  356e98:	464a      	mov	r2, r9
  356e9a:	58ab      	ldr	r3, [r5, r2]
  356e9c:	681b      	ldr	r3, [r3, #0]
  356e9e:	42b3      	cmp	r3, r6
  356ea0:	dce6      	bgt.n	356e70 <_ZN11MenuManager5setupEv+0xa0>
  356ea2:	4644      	mov	r4, r8
  356ea4:	46a8      	mov	r8, r5
  356ea6:	49cb      	ldr	r1, [pc, #812]	(3571d4 <_ZN11MenuManager5setupEv+0x404>)
  356ea8:	466b      	mov	r3, sp
  356eaa:	3354      	adds	r3, #84
  356eac:	1c18      	adds	r0, r3, #0
  356eae:	4441      	add	r1, r8
  356eb0:	2201      	movs	r2, #1
  356eb2:	9300      	str	r3, [sp, #0]
  356eb4:	f013 f81e 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  356eb8:	a90d      	add	r1, sp, #52
  356eba:	2200      	movs	r2, #0
  356ebc:	468b      	mov	fp, r1
  356ebe:	1c08      	adds	r0, r1, #0
  356ec0:	9900      	ldr	r1, [sp, #0]
  356ec2:	f012 fd43 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  356ec6:	4658      	mov	r0, fp
  356ec8:	f012 fbcc 	bl	369664 <_ZN10DataStream7ReadIntEv>
  356ecc:	9a01      	ldr	r2, [sp, #4]
  356ece:	4ec2      	ldr	r6, [pc, #776]	(3571d8 <_ZN11MenuManager5setupEv+0x408>)
  356ed0:	2302      	movs	r3, #2
  356ed2:	1c15      	adds	r5, r2, #0
  356ed4:	4446      	add	r6, r8
  356ed6:	4445      	add	r5, r8
  356ed8:	22d6      	movs	r2, #214
  356eda:	6030      	str	r0, [r6, #0]
  356edc:	1c29      	adds	r1, r5, #0
  356ede:	0052      	lsls	r2, r2, #1
  356ee0:	0080      	lsls	r0, r0, #2
  356ee2:	f72a fb1d 	bl	281520 <_Z11CustomAllocjPKcii>
  356ee6:	6070      	str	r0, [r6, #4]
  356ee8:	6830      	ldr	r0, [r6, #0]
  356eea:	2302      	movs	r3, #2
  356eec:	1c29      	adds	r1, r5, #0
  356eee:	0080      	lsls	r0, r0, #2
  356ef0:	4aba      	ldr	r2, [pc, #744]	(3571dc <_ZN11MenuManager5setupEv+0x40c>)
  356ef2:	f72a fb15 	bl	281520 <_Z11CustomAllocjPKcii>
  356ef6:	4fba      	ldr	r7, [pc, #744]	(3571e0 <_ZN11MenuManager5setupEv+0x410>)
  356ef8:	6833      	ldr	r3, [r6, #0]
  356efa:	4447      	add	r7, r8
  356efc:	6678      	str	r0, [r7, #100]
  356efe:	2b00      	cmp	r3, #0
  356f00:	dd14      	ble.n	356f2c <_ZN11MenuManager5setupEv+0x15c>
  356f02:	2500      	movs	r5, #0
  356f04:	46a1      	mov	r9, r4
  356f06:	46c2      	mov	sl, r8
  356f08:	00ab      	lsls	r3, r5, #2
  356f0a:	4658      	mov	r0, fp
  356f0c:	4698      	mov	r8, r3
  356f0e:	6874      	ldr	r4, [r6, #4]
  356f10:	f012 fce0 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  356f14:	4444      	add	r4, r8
  356f16:	6020      	str	r0, [r4, #0]
  356f18:	6e7b      	ldr	r3, [r7, #100]
  356f1a:	2200      	movs	r2, #0
  356f1c:	4641      	mov	r1, r8
  356f1e:	505a      	str	r2, [r3, r1]
  356f20:	6833      	ldr	r3, [r6, #0]
  356f22:	3501      	adds	r5, #1
  356f24:	42ab      	cmp	r3, r5
  356f26:	dcef      	bgt.n	356f08 <_ZN11MenuManager5setupEv+0x138>
  356f28:	464c      	mov	r4, r9
  356f2a:	46d0      	mov	r8, sl
  356f2c:	4658      	mov	r0, fp
  356f2e:	f013 f897 	bl	36a060 <_ZN6Stream5CloseEv>
  356f32:	9800      	ldr	r0, [sp, #0]
  356f34:	f012 f8c8 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  356f38:	4baa      	ldr	r3, [pc, #680]	(3571e4 <_ZN11MenuManager5setupEv+0x414>)
  356f3a:	4641      	mov	r1, r8
  356f3c:	4aaa      	ldr	r2, [pc, #680]	(3571e8 <_ZN11MenuManager5setupEv+0x418>)
  356f3e:	58cb      	ldr	r3, [r1, r3]
  356f40:	219c      	movs	r1, #156
  356f42:	2084      	movs	r0, #132
  356f44:	681b      	ldr	r3, [r3, #0]
  356f46:	ad04      	add	r5, sp, #16
  356f48:	2601      	movs	r6, #1
  356f4a:	585b      	ldr	r3, [r3, r1]
  356f4c:	6adb      	ldr	r3, [r3, #44]
  356f4e:	6662      	str	r2, [r4, #100]
  356f50:	6762      	str	r2, [r4, #116]
  356f52:	62e3      	str	r3, [r4, #44]
  356f54:	5022      	str	r2, [r4, r0]
  356f56:	2080      	movs	r0, #128
  356f58:	6622      	str	r2, [r4, #96]
  356f5a:	6722      	str	r2, [r4, #112]
  356f5c:	2300      	movs	r3, #0
  356f5e:	5022      	str	r2, [r4, r0]
  356f60:	208c      	movs	r0, #140
  356f62:	66e3      	str	r3, [r4, #108]
  356f64:	67e3      	str	r3, [r4, #124]
  356f66:	5023      	str	r3, [r4, r0]
  356f68:	2094      	movs	r0, #148
  356f6a:	5022      	str	r2, [r4, r0]
  356f6c:	2090      	movs	r0, #144
  356f6e:	5063      	str	r3, [r4, r1]
  356f70:	5022      	str	r2, [r4, r0]
  356f72:	606b      	str	r3, [r5, #4]
  356f74:	60ab      	str	r3, [r5, #8]
  356f76:	60eb      	str	r3, [r5, #12]
  356f78:	612b      	str	r3, [r5, #16]
  356f7a:	616b      	str	r3, [r5, #20]
  356f7c:	61ab      	str	r3, [r5, #24]
  356f7e:	9304      	str	r3, [sp, #16]
  356f80:	23fe      	movs	r3, #254
  356f82:	059b      	lsls	r3, r3, #22
  356f84:	772e      	strb	r6, [r5, #28]
  356f86:	622b      	str	r3, [r5, #32]
  356f88:	f72b fa3e 	bl	282408 <_ZN11Application11GetInstanceEv>
  356f8c:	4b97      	ldr	r3, [pc, #604]	(3571ec <_ZN11MenuManager5setupEv+0x41c>)
  356f8e:	4642      	mov	r2, r8
  356f90:	58c3      	ldr	r3, [r0, r3]
  356f92:	1c28      	adds	r0, r5, #0
  356f94:	691b      	ldr	r3, [r3, #16]
  356f96:	772e      	strb	r6, [r5, #28]
  356f98:	26b4      	movs	r6, #180
  356f9a:	9304      	str	r3, [sp, #16]
  356f9c:	2380      	movs	r3, #128
  356f9e:	009b      	lsls	r3, r3, #2
  356fa0:	60eb      	str	r3, [r5, #12]
  356fa2:	612b      	str	r3, [r5, #16]
  356fa4:	4b92      	ldr	r3, [pc, #584]	(3571f0 <_ZN11MenuManager5setupEv+0x420>)
  356fa6:	58d3      	ldr	r3, [r2, r3]
  356fa8:	606b      	str	r3, [r5, #4]
  356faa:	f05a fe59 	bl	3b1c60 <_ZN8RenderFX10InitializeERNS_24InitializationParametersE>
  356fae:	9b01      	ldr	r3, [sp, #4]
  356fb0:	2092      	movs	r0, #146
  356fb2:	4a90      	ldr	r2, [pc, #576]	(3571f4 <_ZN11MenuManager5setupEv+0x424>)
  356fb4:	1c19      	adds	r1, r3, #0
  356fb6:	4441      	add	r1, r8
  356fb8:	2301      	movs	r3, #1
  356fba:	0040      	lsls	r0, r0, #1
  356fbc:	f72a fab0 	bl	281520 <_Z11CustomAllocjPKcii>
  356fc0:	2292      	movs	r2, #146
  356fc2:	1c05      	adds	r5, r0, #0
  356fc4:	2100      	movs	r1, #0
  356fc6:	0052      	lsls	r2, r2, #1
  356fc8:	f727 ecc6 	blx	27e958 <_stack+0x1fe958>
  356fcc:	1c28      	adds	r0, r5, #0
  356fce:	f05a f8bd 	bl	3b114c <_ZN6MenuFXC2Ev>
  356fd2:	4b89      	ldr	r3, [pc, #548]	(3571f8 <_ZN11MenuManager5setupEv+0x428>)
  356fd4:	4641      	mov	r1, r8
  356fd6:	1c28      	adds	r0, r5, #0
  356fd8:	58cb      	ldr	r3, [r1, r3]
  356fda:	4988      	ldr	r1, [pc, #544]	(3571fc <_ZN11MenuManager5setupEv+0x42c>)
  356fdc:	1c1a      	adds	r2, r3, #0
  356fde:	3208      	adds	r2, #8
  356fe0:	602a      	str	r2, [r5, #0]
  356fe2:	2280      	movs	r2, #128
  356fe4:	0052      	lsls	r2, r2, #1
  356fe6:	3344      	adds	r3, #68
  356fe8:	50ab      	str	r3, [r5, r2]
  356fea:	51a5      	str	r5, [r4, r6]
  356fec:	682b      	ldr	r3, [r5, #0]
  356fee:	2200      	movs	r2, #0
  356ff0:	4441      	add	r1, r8
  356ff2:	689b      	ldr	r3, [r3, #8]
  356ff4:	4798      	blx	r3
  356ff6:	59a0      	ldr	r0, [r4, r6]
  356ff8:	2184      	movs	r1, #132
  356ffa:	f059 fcd5 	bl	3b09a8 <_ZN8RenderFX16SetInputBehaviorEi>
  356ffe:	23f6      	movs	r3, #246
  357000:	005b      	lsls	r3, r3, #1
  357002:	58e5      	ldr	r5, [r4, r3]
  357004:	23f8      	movs	r3, #248
  357006:	005b      	lsls	r3, r3, #1
  357008:	58e3      	ldr	r3, [r4, r3]
  35700a:	22f4      	movs	r2, #244
  35700c:	0052      	lsls	r2, r2, #1
  35700e:	18a6      	adds	r6, r4, r2
  357010:	2b22      	cmp	r3, #34
  357012:	dc01      	bgt.n	357018 <_ZN11MenuManager5setupEv+0x248>
  357014:	f000 fc63 	bl	3578de <_ZN11MenuManager5setupEv+0xb0e>
  357018:	2d22      	cmp	r5, #34
  35701a:	dc07      	bgt.n	35702c <_ZN11MenuManager5setupEv+0x25c>
  35701c:	00ab      	lsls	r3, r5, #2
  35701e:	2100      	movs	r1, #0
  357020:	6832      	ldr	r2, [r6, #0]
  357022:	3501      	adds	r5, #1
  357024:	50d1      	str	r1, [r2, r3]
  357026:	3304      	adds	r3, #4
  357028:	2d23      	cmp	r5, #35
  35702a:	d1f9      	bne.n	357020 <_ZN11MenuManager5setupEv+0x250>
  35702c:	23f6      	movs	r3, #246
  35702e:	0059      	lsls	r1, r3, #1
  357030:	2323      	movs	r3, #35
  357032:	5063      	str	r3, [r4, r1]
  357034:	9b01      	ldr	r3, [sp, #4]
  357036:	26f4      	movs	r6, #244
  357038:	0076      	lsls	r6, r6, #1
  35703a:	59a2      	ldr	r2, [r4, r6]
  35703c:	1c1d      	adds	r5, r3, #0
  35703e:	4445      	add	r5, r8
  357040:	4689      	mov	r9, r1
  357042:	4692      	mov	sl, r2
  357044:	1c29      	adds	r1, r5, #0
  357046:	4a6e      	ldr	r2, [pc, #440]	(357200 <_ZN11MenuManager5setupEv+0x430>)
  357048:	2301      	movs	r3, #1
  35704a:	2038      	movs	r0, #56
  35704c:	f72a fa68 	bl	281520 <_Z11CustomAllocjPKcii>
  357050:	1c07      	adds	r7, r0, #0
  357052:	f008 fa75 	bl	35f540 <_ZN7Widgets8MainMenuC1Ev>
  357056:	4651      	mov	r1, sl
  357058:	600f      	str	r7, [r1, #0]
  35705a:	59a2      	ldr	r2, [r4, r6]
  35705c:	1c29      	adds	r1, r5, #0
  35705e:	2301      	movs	r3, #1
  357060:	4692      	mov	sl, r2
  357062:	22ea      	movs	r2, #234
  357064:	0052      	lsls	r2, r2, #1
  357066:	204c      	movs	r0, #76
  357068:	f72a fa5a 	bl	281520 <_Z11CustomAllocjPKcii>
  35706c:	1c07      	adds	r7, r0, #0
  35706e:	f008 fd87 	bl	35fb80 <_ZN7Widgets6IGMenuC1Ev>
  357072:	4653      	mov	r3, sl
  357074:	605f      	str	r7, [r3, #4]
  357076:	59a1      	ldr	r1, [r4, r6]
  357078:	4a62      	ldr	r2, [pc, #392]	(357204 <_ZN11MenuManager5setupEv+0x434>)
  35707a:	2301      	movs	r3, #1
  35707c:	468a      	mov	sl, r1
  35707e:	201c      	movs	r0, #28
  357080:	1c29      	adds	r1, r5, #0
  357082:	f72a fa4d 	bl	281520 <_Z11CustomAllocjPKcii>
  357086:	1c07      	adds	r7, r0, #0
  357088:	f008 fd46 	bl	35fb18 <_ZN7Widgets9ObjectiveC1Ev>
  35708c:	4652      	mov	r2, sl
  35708e:	6097      	str	r7, [r2, #8]
  357090:	59a3      	ldr	r3, [r4, r6]
  357092:	22eb      	movs	r2, #235
  357094:	1c29      	adds	r1, r5, #0
  357096:	469a      	mov	sl, r3
  357098:	0052      	lsls	r2, r2, #1
  35709a:	2301      	movs	r3, #1
  35709c:	204c      	movs	r0, #76
  35709e:	f72a fa3f 	bl	281520 <_Z11CustomAllocjPKcii>
  3570a2:	1c07      	adds	r7, r0, #0
  3570a4:	f008 fbbc 	bl	35f820 <_ZN7Widgets4ShopC1Ev>
  3570a8:	4651      	mov	r1, sl
  3570aa:	60cf      	str	r7, [r1, #12]
  3570ac:	59a2      	ldr	r2, [r4, r6]
  3570ae:	1c29      	adds	r1, r5, #0
  3570b0:	2301      	movs	r3, #1
  3570b2:	4692      	mov	sl, r2
  3570b4:	2038      	movs	r0, #56
  3570b6:	4a54      	ldr	r2, [pc, #336]	(357208 <_ZN11MenuManager5setupEv+0x438>)
  3570b8:	f72a fa32 	bl	281520 <_Z11CustomAllocjPKcii>
  3570bc:	1c07      	adds	r7, r0, #0
  3570be:	f008 fcd3 	bl	35fa68 <_ZN7Widgets9MapLegendC1Ev>
  3570c2:	4653      	mov	r3, sl
  3570c4:	611f      	str	r7, [r3, #16]
  3570c6:	59a1      	ldr	r1, [r4, r6]
  3570c8:	22ec      	movs	r2, #236
  3570ca:	0052      	lsls	r2, r2, #1
  3570cc:	468a      	mov	sl, r1
  3570ce:	2301      	movs	r3, #1
  3570d0:	1c29      	adds	r1, r5, #0
  3570d2:	2018      	movs	r0, #24
  3570d4:	f72a fa24 	bl	281520 <_Z11CustomAllocjPKcii>
  3570d8:	1c07      	adds	r7, r0, #0
  3570da:	f008 fb15 	bl	35f708 <_ZN7Widgets10CorruptionC1Ev>
  3570de:	4652      	mov	r2, sl
  3570e0:	6157      	str	r7, [r2, #20]
  3570e2:	59a3      	ldr	r3, [r4, r6]
  3570e4:	1c29      	adds	r1, r5, #0
  3570e6:	4a49      	ldr	r2, [pc, #292]	(35720c <_ZN11MenuManager5setupEv+0x43c>)
  3570e8:	469a      	mov	sl, r3
  3570ea:	2020      	movs	r0, #32
  3570ec:	2301      	movs	r3, #1
  3570ee:	f72a fa17 	bl	281520 <_Z11CustomAllocjPKcii>
  3570f2:	1c07      	adds	r7, r0, #0
  3570f4:	f008 fc30 	bl	35f958 <_ZN7Widgets7MissionC1Ev>
  3570f8:	4651      	mov	r1, sl
  3570fa:	618f      	str	r7, [r1, #24]
  3570fc:	59a2      	ldr	r2, [r4, r6]
  3570fe:	1c29      	adds	r1, r5, #0
  357100:	2301      	movs	r3, #1
  357102:	4692      	mov	sl, r2
  357104:	22ed      	movs	r2, #237
  357106:	0052      	lsls	r2, r2, #1
  357108:	2018      	movs	r0, #24
  35710a:	f72a fa09 	bl	281520 <_Z11CustomAllocjPKcii>
  35710e:	1c07      	adds	r7, r0, #0
  357110:	f008 fb56 	bl	35f7c0 <_ZN7Widgets7VolumesC1Ev>
  357114:	4653      	mov	r3, sl
  357116:	61df      	str	r7, [r3, #28]
  357118:	59a1      	ldr	r1, [r4, r6]
  35711a:	4a3d      	ldr	r2, [pc, #244]	(357210 <_ZN11MenuManager5setupEv+0x440>)
  35711c:	2301      	movs	r3, #1
  35711e:	468a      	mov	sl, r1
  357120:	201c      	movs	r0, #28
  357122:	1c29      	adds	r1, r5, #0
  357124:	f72a f9fc 	bl	281520 <_Z11CustomAllocjPKcii>
  357128:	1c07      	adds	r7, r0, #0
  35712a:	f008 fb19 	bl	35f760 <_ZN7Widgets8ControlsC1Ev>
  35712e:	4652      	mov	r2, sl
  357130:	6217      	str	r7, [r2, #32]
  357132:	59a3      	ldr	r3, [r4, r6]
  357134:	22ee      	movs	r2, #238
  357136:	1c29      	adds	r1, r5, #0
  357138:	469a      	mov	sl, r3
  35713a:	0052      	lsls	r2, r2, #1
  35713c:	2301      	movs	r3, #1
  35713e:	2018      	movs	r0, #24
  357140:	f72a f9ee 	bl	281520 <_Z11CustomAllocjPKcii>
  357144:	1c07      	adds	r7, r0, #0
  357146:	f008 fab3 	bl	35f6b0 <_ZN7Widgets8LanguageC1Ev>
  35714a:	4651      	mov	r1, sl
  35714c:	624f      	str	r7, [r1, #36]
  35714e:	59a2      	ldr	r2, [r4, r6]
  357150:	1c29      	adds	r1, r5, #0
  357152:	2301      	movs	r3, #1
  357154:	4692      	mov	sl, r2
  357156:	2018      	movs	r0, #24
  357158:	4a2e      	ldr	r2, [pc, #184]	(357214 <_ZN11MenuManager5setupEv+0x444>)
  35715a:	f72a f9e1 	bl	281520 <_Z11CustomAllocjPKcii>
  35715e:	1c07      	adds	r7, r0, #0
  357160:	f008 fdfa 	bl	35fd58 <_ZN7Widgets11AchievementC1Ev>
  357164:	4653      	mov	r3, sl
  357166:	629f      	str	r7, [r3, #40]
  357168:	59a1      	ldr	r1, [r4, r6]
  35716a:	22ef      	movs	r2, #239
  35716c:	0052      	lsls	r2, r2, #1
  35716e:	468a      	mov	sl, r1
  357170:	2301      	movs	r3, #1
  357172:	1c29      	adds	r1, r5, #0
  357174:	2090      	movs	r0, #144
  357176:	f72a f9d3 	bl	281520 <_Z11CustomAllocjPKcii>
  35717a:	1c07      	adds	r7, r0, #0
  35717c:	f008 ffb4 	bl	3600e8 <_ZN7Widgets12AchievementsC1Ev>
  357180:	4652      	mov	r2, sl
  357182:	62d7      	str	r7, [r2, #44]
  357184:	59a3      	ldr	r3, [r4, r6]
  357186:	20b2      	movs	r0, #178
  357188:	1c29      	adds	r1, r5, #0
  35718a:	469a      	mov	sl, r3
  35718c:	4a22      	ldr	r2, [pc, #136]	(357218 <_ZN11MenuManager5setupEv+0x448>)
  35718e:	2301      	movs	r3, #1
  357190:	0040      	lsls	r0, r0, #1
  357192:	f72a f9c5 	bl	281520 <_Z11CustomAllocjPKcii>
  357196:	1c07      	adds	r7, r0, #0
  357198:	f008 ff42 	bl	360020 <_ZN7Widgets10StatisticsC1Ev>
  35719c:	4651      	mov	r1, sl
  35719e:	630f      	str	r7, [r1, #48]
  3571a0:	59a2      	ldr	r2, [r4, r6]
  3571a2:	1c29      	adds	r1, r5, #0
  3571a4:	e03a      	b.n	35721c <_ZN11MenuManager5setupEv+0x44c>
  3571a6:	46c0      	nop			(mov r8, r8)
  3571a8:	0031cda0 	.word	0x0031cda0
  3571ac:	00002ec8 	.word	0x00002ec8
  3571b0:	fffff764 	.word	0xfffff764
  3571b4:	00000894 	.word	0x00000894
  3571b8:	fff4f7f4 	.word	0xfff4f7f4
  3571bc:	00000474 	.word	0x00000474
  3571c0:	00002474 	.word	0x00002474
  3571c4:	fff4f7a4 	.word	0xfff4f7a4
  3571c8:	0000019f 	.word	0x0000019f
  3571cc:	000032a0 	.word	0x000032a0
  3571d0:	000001a3 	.word	0x000001a3
  3571d4:	fff4f808 	.word	0xfff4f808
  3571d8:	004343b4 	.word	0x004343b4
  3571dc:	000001ad 	.word	0x000001ad
  3571e0:	00434db4 	.word	0x00434db4
  3571e4:	000034a4 	.word	0x000034a4
  3571e8:	bf800000 	.word	0xbf800000
  3571ec:	000179bc 	.word	0x000179bc
  3571f0:	00000ea0 	.word	0x00000ea0
  3571f4:	000001cb 	.word	0x000001cb
  3571f8:	00002588 	.word	0x00002588
  3571fc:	fff4f820 	.word	0xfff4f820
  357200:	000001d3 	.word	0x000001d3
  357204:	000001d5 	.word	0x000001d5
  357208:	000001d7 	.word	0x000001d7
  35720c:	000001d9 	.word	0x000001d9
  357210:	000001db 	.word	0x000001db
  357214:	000001dd 	.word	0x000001dd
  357218:	000001df 	.word	0x000001df
  35721c:	2301      	movs	r3, #1
  35721e:	4692      	mov	sl, r2
  357220:	22f0      	movs	r2, #240
  357222:	0052      	lsls	r2, r2, #1
  357224:	2018      	movs	r0, #24
  357226:	f72a f97b 	bl	281520 <_Z11CustomAllocjPKcii>
  35722a:	1c07      	adds	r7, r0, #0
  35722c:	f008 f9e0 	bl	35f5f0 <_ZN7Widgets4HelpC1Ev>
  357230:	4653      	mov	r3, sl
  357232:	635f      	str	r7, [r3, #52]
  357234:	59a1      	ldr	r1, [r4, r6]
  357236:	4afa      	ldr	r2, [pc, #1000]	(357620 <_ZN11MenuManager5setupEv+0x850>)
  357238:	2301      	movs	r3, #1
  35723a:	468a      	mov	sl, r1
  35723c:	2098      	movs	r0, #152
  35723e:	1c29      	adds	r1, r5, #0
  357240:	f72a f96e 	bl	281520 <_Z11CustomAllocjPKcii>
  357244:	1c07      	adds	r7, r0, #0
  357246:	f008 ffab 	bl	3601a0 <_ZN7Widgets5AboutC1Ev>
  35724a:	4652      	mov	r2, sl
  35724c:	6397      	str	r7, [r2, #56]
  35724e:	59a3      	ldr	r3, [r4, r6]
  357250:	22f1      	movs	r2, #241
  357252:	1c29      	adds	r1, r5, #0
  357254:	469a      	mov	sl, r3
  357256:	0052      	lsls	r2, r2, #1
  357258:	2301      	movs	r3, #1
  35725a:	2018      	movs	r0, #24
  35725c:	f72a f960 	bl	281520 <_Z11CustomAllocjPKcii>
  357260:	1c07      	adds	r7, r0, #0
  357262:	f008 fe35 	bl	35fed0 <_ZN7Widgets5TitleC1Ev>
  357266:	4651      	mov	r1, sl
  357268:	63cf      	str	r7, [r1, #60]
  35726a:	59a2      	ldr	r2, [r4, r6]
  35726c:	1c29      	adds	r1, r5, #0
  35726e:	2301      	movs	r3, #1
  357270:	4692      	mov	sl, r2
  357272:	2014      	movs	r0, #20
  357274:	4aeb      	ldr	r2, [pc, #940]	(357624 <_ZN11MenuManager5setupEv+0x854>)
  357276:	f72a f953 	bl	281520 <_Z11CustomAllocjPKcii>
  35727a:	1c07      	adds	r7, r0, #0
  35727c:	f008 fb9c 	bl	35f9b8 <_ZN7Widgets5MoneyC1Ev>
  357280:	4653      	mov	r3, sl
  357282:	641f      	str	r7, [r3, #64]
  357284:	59a1      	ldr	r1, [r4, r6]
  357286:	22f2      	movs	r2, #242
  357288:	0052      	lsls	r2, r2, #1
  35728a:	468a      	mov	sl, r1
  35728c:	2301      	movs	r3, #1
  35728e:	1c29      	adds	r1, r5, #0
  357290:	2014      	movs	r0, #20
  357292:	f72a f945 	bl	281520 <_Z11CustomAllocjPKcii>
  357296:	1c07      	adds	r7, r0, #0
  357298:	f008 fdf2 	bl	35fe80 <_ZN7Widgets10ContentBoxC1Ev>
  35729c:	4652      	mov	r2, sl
  35729e:	6457      	str	r7, [r2, #68]
  3572a0:	59a3      	ldr	r3, [r4, r6]
  3572a2:	1c29      	adds	r1, r5, #0
  3572a4:	4ae0      	ldr	r2, [pc, #896]	(357628 <_ZN11MenuManager5setupEv+0x858>)
  3572a6:	469a      	mov	sl, r3
  3572a8:	201c      	movs	r0, #28
  3572aa:	2301      	movs	r3, #1
  3572ac:	f72a f938 	bl	281520 <_Z11CustomAllocjPKcii>
  3572b0:	1c07      	adds	r7, r0, #0
  3572b2:	f008 fba9 	bl	35fa08 <_ZN7Widgets6ArrowsC1Ev>
  3572b6:	4651      	mov	r1, sl
  3572b8:	648f      	str	r7, [r1, #72]
  3572ba:	59a2      	ldr	r2, [r4, r6]
  3572bc:	1c29      	adds	r1, r5, #0
  3572be:	2301      	movs	r3, #1
  3572c0:	4692      	mov	sl, r2
  3572c2:	22f3      	movs	r2, #243
  3572c4:	0052      	lsls	r2, r2, #1
  3572c6:	2014      	movs	r0, #20
  3572c8:	f72a f92a 	bl	281520 <_Z11CustomAllocjPKcii>
  3572cc:	1c07      	adds	r7, r0, #0
  3572ce:	f008 fe7f 	bl	35ffd0 <_ZN7Widgets16BackgroundInGameC1Ev>
  3572d2:	4653      	mov	r3, sl
  3572d4:	64df      	str	r7, [r3, #76]
  3572d6:	59a3      	ldr	r3, [r4, r6]
  3572d8:	1c29      	adds	r1, r5, #0
  3572da:	4ad4      	ldr	r2, [pc, #848]	(35762c <_ZN11MenuManager5setupEv+0x85c>)
  3572dc:	3380      	adds	r3, #128
  3572de:	469a      	mov	sl, r3
  3572e0:	2014      	movs	r0, #20
  3572e2:	2301      	movs	r3, #1
  3572e4:	f72a f91c 	bl	281520 <_Z11CustomAllocjPKcii>
  3572e8:	1c07      	adds	r7, r0, #0
  3572ea:	f008 fe49 	bl	35ff80 <_ZN7Widgets11BlackTopBarC1Ev>
  3572ee:	4651      	mov	r1, sl
  3572f0:	600f      	str	r7, [r1, #0]
  3572f2:	59a2      	ldr	r2, [r4, r6]
  3572f4:	1c29      	adds	r1, r5, #0
  3572f6:	2301      	movs	r3, #1
  3572f8:	4692      	mov	sl, r2
  3572fa:	2014      	movs	r0, #20
  3572fc:	1c32      	adds	r2, r6, #0
  3572fe:	f72a f90f 	bl	281520 <_Z11CustomAllocjPKcii>
  357302:	1c07      	adds	r7, r0, #0
  357304:	f008 fe14 	bl	35ff30 <_ZN7Widgets18BackgroundMainMenuC1Ev>
  357308:	4653      	mov	r3, sl
  35730a:	651f      	str	r7, [r3, #80]
  35730c:	59a1      	ldr	r1, [r4, r6]
  35730e:	4ac8      	ldr	r2, [pc, #800]	(357630 <_ZN11MenuManager5setupEv+0x860>)
  357310:	2301      	movs	r3, #1
  357312:	468a      	mov	sl, r1
  357314:	201c      	movs	r0, #28
  357316:	1c29      	adds	r1, r5, #0
  357318:	f72a f902 	bl	281520 <_Z11CustomAllocjPKcii>
  35731c:	49c5      	ldr	r1, [pc, #788]	(357634 <_ZN11MenuManager5setupEv+0x864>)
  35731e:	1c07      	adds	r7, r0, #0
  357320:	4441      	add	r1, r8
  357322:	f008 fccd 	bl	35fcc0 <_ZN7Widgets7ConfirmC1EPKc>
  357326:	4652      	mov	r2, sl
  357328:	6557      	str	r7, [r2, #84]
  35732a:	22f5      	movs	r2, #245
  35732c:	1c29      	adds	r1, r5, #0
  35732e:	0052      	lsls	r2, r2, #1
  357330:	2301      	movs	r3, #1
  357332:	2014      	movs	r0, #20
  357334:	f72a f8f4 	bl	281520 <_Z11CustomAllocjPKcii>
  357338:	49bf      	ldr	r1, [pc, #764]	(357638 <_ZN11MenuManager5setupEv+0x868>)
  35733a:	1c07      	adds	r7, r0, #0
  35733c:	4441      	add	r1, r8
  35733e:	f008 f8b3 	bl	35f4a8 <_ZN10MenuWidgetC1EPKc>
  357342:	59a3      	ldr	r3, [r4, r6]
  357344:	1c29      	adds	r1, r5, #0
  357346:	4abd      	ldr	r2, [pc, #756]	(35763c <_ZN11MenuManager5setupEv+0x86c>)
  357348:	659f      	str	r7, [r3, #88]
  35734a:	59a3      	ldr	r3, [r4, r6]
  35734c:	202c      	movs	r0, #44
  35734e:	469a      	mov	sl, r3
  357350:	2301      	movs	r3, #1
  357352:	f72a f8e5 	bl	281520 <_Z11CustomAllocjPKcii>
  357356:	49ba      	ldr	r1, [pc, #744]	(357640 <_ZN11MenuManager5setupEv+0x870>)
  357358:	1c07      	adds	r7, r0, #0
  35735a:	4441      	add	r1, r8
  35735c:	f008 fd2c 	bl	35fdb8 <_ZN7Widgets8TutorialC1EPKc>
  357360:	4651      	mov	r1, sl
  357362:	65cf      	str	r7, [r1, #92]
  357364:	59a2      	ldr	r2, [r4, r6]
  357366:	1c29      	adds	r1, r5, #0
  357368:	2301      	movs	r3, #1
  35736a:	4692      	mov	sl, r2
  35736c:	202c      	movs	r0, #44
  35736e:	464a      	mov	r2, r9
  357370:	f72a f8d6 	bl	281520 <_Z11CustomAllocjPKcii>
  357374:	1c07      	adds	r7, r0, #0
  357376:	f008 fd57 	bl	35fe28 <_ZN7Widgets16BlockingTutorialC1Ev>
  35737a:	4653      	mov	r3, sl
  35737c:	661f      	str	r7, [r3, #96]
  35737e:	1c29      	adds	r1, r5, #0
  357380:	4ab0      	ldr	r2, [pc, #704]	(357644 <_ZN11MenuManager5setupEv+0x874>)
  357382:	2301      	movs	r3, #1
  357384:	2014      	movs	r0, #20
  357386:	f72a f8cb 	bl	281520 <_Z11CustomAllocjPKcii>
  35738a:	49af      	ldr	r1, [pc, #700]	(357648 <_ZN11MenuManager5setupEv+0x878>)
  35738c:	1c07      	adds	r7, r0, #0
  35738e:	4441      	add	r1, r8
  357390:	f008 f88a 	bl	35f4a8 <_ZN10MenuWidgetC1EPKc>
  357394:	59a3      	ldr	r3, [r4, r6]
  357396:	22f7      	movs	r2, #247
  357398:	1c29      	adds	r1, r5, #0
  35739a:	669f      	str	r7, [r3, #104]
  35739c:	0052      	lsls	r2, r2, #1
  35739e:	2301      	movs	r3, #1
  3573a0:	2014      	movs	r0, #20
  3573a2:	f72a f8bd 	bl	281520 <_Z11CustomAllocjPKcii>
  3573a6:	49a9      	ldr	r1, [pc, #676]	(35764c <_ZN11MenuManager5setupEv+0x87c>)
  3573a8:	1c07      	adds	r7, r0, #0
  3573aa:	4441      	add	r1, r8
  3573ac:	f008 f87c 	bl	35f4a8 <_ZN10MenuWidgetC1EPKc>
  3573b0:	59a3      	ldr	r3, [r4, r6]
  3573b2:	1c29      	adds	r1, r5, #0
  3573b4:	4aa6      	ldr	r2, [pc, #664]	(357650 <_ZN11MenuManager5setupEv+0x880>)
  3573b6:	66df      	str	r7, [r3, #108]
  3573b8:	2014      	movs	r0, #20
  3573ba:	2301      	movs	r3, #1
  3573bc:	f72a f8b0 	bl	281520 <_Z11CustomAllocjPKcii>
  3573c0:	49a4      	ldr	r1, [pc, #656]	(357654 <_ZN11MenuManager5setupEv+0x884>)
  3573c2:	1c07      	adds	r7, r0, #0
  3573c4:	4441      	add	r1, r8
  3573c6:	f008 f86f 	bl	35f4a8 <_ZN10MenuWidgetC1EPKc>
  3573ca:	59a3      	ldr	r3, [r4, r6]
  3573cc:	22f8      	movs	r2, #248
  3573ce:	1c29      	adds	r1, r5, #0
  3573d0:	665f      	str	r7, [r3, #100]
  3573d2:	0052      	lsls	r2, r2, #1
  3573d4:	2301      	movs	r3, #1
  3573d6:	2014      	movs	r0, #20
  3573d8:	f72a f8a2 	bl	281520 <_Z11CustomAllocjPKcii>
  3573dc:	499e      	ldr	r1, [pc, #632]	(357658 <_ZN11MenuManager5setupEv+0x888>)
  3573de:	1c07      	adds	r7, r0, #0
  3573e0:	4441      	add	r1, r8
  3573e2:	f008 f861 	bl	35f4a8 <_ZN10MenuWidgetC1EPKc>
  3573e6:	59a3      	ldr	r3, [r4, r6]
  3573e8:	4a9c      	ldr	r2, [pc, #624]	(35765c <_ZN11MenuManager5setupEv+0x88c>)
  3573ea:	201c      	movs	r0, #28
  3573ec:	67df      	str	r7, [r3, #124]
  3573ee:	59a1      	ldr	r1, [r4, r6]
  3573f0:	2301      	movs	r3, #1
  3573f2:	468a      	mov	sl, r1
  3573f4:	1c29      	adds	r1, r5, #0
  3573f6:	f72a f893 	bl	281520 <_Z11CustomAllocjPKcii>
  3573fa:	1c07      	adds	r7, r0, #0
  3573fc:	f008 f928 	bl	35f650 <_ZN7Widgets11GameSettingC1Ev>
  357400:	4652      	mov	r2, sl
  357402:	6717      	str	r7, [r2, #112]
  357404:	59a3      	ldr	r3, [r4, r6]
  357406:	22f9      	movs	r2, #249
  357408:	1c29      	adds	r1, r5, #0
  35740a:	469a      	mov	sl, r3
  35740c:	0052      	lsls	r2, r2, #1
  35740e:	2301      	movs	r3, #1
  357410:	2018      	movs	r0, #24
  357412:	f72a f885 	bl	281520 <_Z11CustomAllocjPKcii>
  357416:	1c07      	adds	r7, r0, #0
  357418:	f008 fc06 	bl	35fc28 <_ZN7Widgets8BlackBoxC1Ev>
  35741c:	4651      	mov	r1, sl
  35741e:	674f      	str	r7, [r1, #116]
  357420:	59a2      	ldr	r2, [r4, r6]
  357422:	1c29      	adds	r1, r5, #0
  357424:	2301      	movs	r3, #1
  357426:	4692      	mov	sl, r2
  357428:	2020      	movs	r0, #32
  35742a:	4a8d      	ldr	r2, [pc, #564]	(357660 <_ZN11MenuManager5setupEv+0x890>)
  35742c:	f72a f878 	bl	281520 <_Z11CustomAllocjPKcii>
  357430:	1c07      	adds	r7, r0, #0
  357432:	f008 fc65 	bl	35fd00 <_ZN7Widgets14ConfirmPaymentC1Ev>
  357436:	4653      	mov	r3, sl
  357438:	679f      	str	r7, [r3, #120]
  35743a:	59a3      	ldr	r3, [r4, r6]
  35743c:	1c29      	adds	r1, r5, #0
  35743e:	4a89      	ldr	r2, [pc, #548]	(357664 <_ZN11MenuManager5setupEv+0x894>)
  357440:	3384      	adds	r3, #132
  357442:	469a      	mov	sl, r3
  357444:	2014      	movs	r0, #20
  357446:	2301      	movs	r3, #1
  357448:	f72a f86a 	bl	281520 <_Z11CustomAllocjPKcii>
  35744c:	1c07      	adds	r7, r0, #0
  35744e:	f008 fa5b 	bl	35f908 <_ZN7Widgets7DemoBuyC1Ev>
  357452:	4651      	mov	r1, sl
  357454:	22fb      	movs	r2, #251
  357456:	600f      	str	r7, [r1, #0]
  357458:	0052      	lsls	r2, r2, #1
  35745a:	1c29      	adds	r1, r5, #0
  35745c:	2301      	movs	r3, #1
  35745e:	2014      	movs	r0, #20
  357460:	59a7      	ldr	r7, [r4, r6]
  357462:	f72a f85d 	bl	281520 <_Z11CustomAllocjPKcii>
  357466:	3788      	adds	r7, #136
  357468:	1c06      	adds	r6, r0, #0
  35746a:	f008 fa25 	bl	35f8b8 <_ZN7Widgets17BackgroundDemoBuyC1Ev>
  35746e:	603e      	str	r6, [r7, #0]
  357470:	26b4      	movs	r6, #180
  357472:	59a2      	ldr	r2, [r4, r6]
  357474:	1c29      	adds	r1, r5, #0
  357476:	2301      	movs	r3, #1
  357478:	4691      	mov	r9, r2
  35747a:	22fd      	movs	r2, #253
  35747c:	0052      	lsls	r2, r2, #1
  35747e:	2074      	movs	r0, #116
  357480:	f72a f84e 	bl	281520 <_Z11CustomAllocjPKcii>
  357484:	4f78      	ldr	r7, [pc, #480]	(357668 <_ZN11MenuManager5setupEv+0x898>)
  357486:	4682      	mov	sl, r0
  357488:	f005 fc6c 	bl	35cd64 <_ZN5Menus8MainMenuC1Ev>
  35748c:	4447      	add	r7, r8
  35748e:	4648      	mov	r0, r9
  357490:	4651      	mov	r1, sl
  357492:	1c3a      	adds	r2, r7, #0
  357494:	f05d fd98 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  357498:	59a3      	ldr	r3, [r4, r6]
  35749a:	22fe      	movs	r2, #254
  35749c:	1c29      	adds	r1, r5, #0
  35749e:	4699      	mov	r9, r3
  3574a0:	0052      	lsls	r2, r2, #1
  3574a2:	2301      	movs	r3, #1
  3574a4:	2078      	movs	r0, #120
  3574a6:	f72a f83b 	bl	281520 <_Z11CustomAllocjPKcii>
  3574aa:	4682      	mov	sl, r0
  3574ac:	f006 fc76 	bl	35dd9c <_ZN5Menus3MapC1Ev>
  3574b0:	4648      	mov	r0, r9
  3574b2:	4651      	mov	r1, sl
  3574b4:	1c3a      	adds	r2, r7, #0
  3574b6:	f05d fd87 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  3574ba:	59a1      	ldr	r1, [r4, r6]
  3574bc:	22ff      	movs	r2, #255
  3574be:	2301      	movs	r3, #1
  3574c0:	4689      	mov	r9, r1
  3574c2:	0052      	lsls	r2, r2, #1
  3574c4:	1c29      	adds	r1, r5, #0
  3574c6:	2074      	movs	r0, #116
  3574c8:	f72a f82a 	bl	281520 <_Z11CustomAllocjPKcii>
  3574cc:	4682      	mov	sl, r0
  3574ce:	f006 fc0d 	bl	35dcec <_ZN5Menus15ServiceMissionsC1Ev>
  3574d2:	4648      	mov	r0, r9
  3574d4:	4651      	mov	r1, sl
  3574d6:	1c3a      	adds	r2, r7, #0
  3574d8:	f05d fd76 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  3574dc:	59a2      	ldr	r2, [r4, r6]
  3574de:	2301      	movs	r3, #1
  3574e0:	1c29      	adds	r1, r5, #0
  3574e2:	4691      	mov	r9, r2
  3574e4:	207c      	movs	r0, #124
  3574e6:	4a61      	ldr	r2, [pc, #388]	(35766c <_ZN11MenuManager5setupEv+0x89c>)
  3574e8:	f72a f81a 	bl	281520 <_Z11CustomAllocjPKcii>
  3574ec:	4960      	ldr	r1, [pc, #384]	(357670 <_ZN11MenuManager5setupEv+0x8a0>)
  3574ee:	4682      	mov	sl, r0
  3574f0:	4441      	add	r1, r8
  3574f2:	f006 fb43 	bl	35db7c <_ZN5Menus17ServiceWeaponShopC1EPKc>
  3574f6:	4648      	mov	r0, r9
  3574f8:	4651      	mov	r1, sl
  3574fa:	1c3a      	adds	r2, r7, #0
  3574fc:	f05d fd64 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  357500:	59a3      	ldr	r3, [r4, r6]
  357502:	2280      	movs	r2, #128
  357504:	1c29      	adds	r1, r5, #0
  357506:	4699      	mov	r9, r3
  357508:	0092      	lsls	r2, r2, #2
  35750a:	2301      	movs	r3, #1
  35750c:	2078      	movs	r0, #120
  35750e:	f72a f807 	bl	281520 <_Z11CustomAllocjPKcii>
  357512:	4958      	ldr	r1, [pc, #352]	(357674 <_ZN11MenuManager5setupEv+0x8a4>)
  357514:	4682      	mov	sl, r0
  357516:	4441      	add	r1, r8
  357518:	f006 fa84 	bl	35da24 <_ZN5Menus16ServiceCarRentalC1EPKc>
  35751c:	4648      	mov	r0, r9
  35751e:	4651      	mov	r1, sl
  357520:	1c3a      	adds	r2, r7, #0
  357522:	f05d fd51 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  357526:	59a1      	ldr	r1, [r4, r6]
  357528:	2301      	movs	r3, #1
  35752a:	4a53      	ldr	r2, [pc, #332]	(357678 <_ZN11MenuManager5setupEv+0x8a8>)
  35752c:	4689      	mov	r9, r1
  35752e:	2070      	movs	r0, #112
  357530:	1c29      	adds	r1, r5, #0
  357532:	f729 fff5 	bl	281520 <_Z11CustomAllocjPKcii>
  357536:	4682      	mov	sl, r0
  357538:	f006 fa34 	bl	35d9a4 <_ZN5Menus17ServiceCorruptionC1Ev>
  35753c:	4648      	mov	r0, r9
  35753e:	4651      	mov	r1, sl
  357540:	1c3a      	adds	r2, r7, #0
  357542:	f05d fd41 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  357546:	59a2      	ldr	r2, [r4, r6]
  357548:	1c29      	adds	r1, r5, #0
  35754a:	2301      	movs	r3, #1
  35754c:	4691      	mov	r9, r2
  35754e:	2074      	movs	r0, #116
  357550:	4a4a      	ldr	r2, [pc, #296]	(35767c <_ZN11MenuManager5setupEv+0x8ac>)
  357552:	f729 ffe5 	bl	281520 <_Z11CustomAllocjPKcii>
  357556:	4682      	mov	sl, r0
  357558:	f006 f9a8 	bl	35d8ac <_ZN5Menus13OptionVolumesC1Ev>
  35755c:	4648      	mov	r0, r9
  35755e:	4651      	mov	r1, sl
  357560:	1c3a      	adds	r2, r7, #0
  357562:	f05d fd31 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  357566:	59a3      	ldr	r3, [r4, r6]
  357568:	2281      	movs	r2, #129
  35756a:	1c29      	adds	r1, r5, #0
  35756c:	4699      	mov	r9, r3
  35756e:	0092      	lsls	r2, r2, #2
  357570:	2301      	movs	r3, #1
  357572:	2070      	movs	r0, #112
  357574:	f729 ffd4 	bl	281520 <_Z11CustomAllocjPKcii>
  357578:	4682      	mov	sl, r0
  35757a:	f006 f95b 	bl	35d834 <_ZN5Menus14OptionControlsC1Ev>
  35757e:	4648      	mov	r0, r9
  357580:	4651      	mov	r1, sl
  357582:	1c3a      	adds	r2, r7, #0
  357584:	f05d fd20 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  357588:	59a1      	ldr	r1, [r4, r6]
  35758a:	2301      	movs	r3, #1
  35758c:	4a3c      	ldr	r2, [pc, #240]	(357680 <_ZN11MenuManager5setupEv+0x8b0>)
  35758e:	4689      	mov	r9, r1
  357590:	2070      	movs	r0, #112
  357592:	1c29      	adds	r1, r5, #0
  357594:	f729 ffc4 	bl	281520 <_Z11CustomAllocjPKcii>
  357598:	4682      	mov	sl, r0
  35759a:	f006 f90f 	bl	35d7bc <_ZN5Menus14OptionLanguageC1Ev>
  35759e:	4648      	mov	r0, r9
  3575a0:	4651      	mov	r1, sl
  3575a2:	1c3a      	adds	r2, r7, #0
  3575a4:	f05d fd10 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  3575a8:	59a2      	ldr	r2, [r4, r6]
  3575aa:	1c29      	adds	r1, r5, #0
  3575ac:	2301      	movs	r3, #1
  3575ae:	4691      	mov	r9, r2
  3575b0:	20a4      	movs	r0, #164
  3575b2:	4a34      	ldr	r2, [pc, #208]	(357684 <_ZN11MenuManager5setupEv+0x8b4>)
  3575b4:	f729 ffb4 	bl	281520 <_Z11CustomAllocjPKcii>
  3575b8:	4682      	mov	sl, r0
  3575ba:	f005 ff6f 	bl	35d49c <_ZN5Menus18OptionGameSettingsC1Ev>
  3575be:	4648      	mov	r0, r9
  3575c0:	4651      	mov	r1, sl
  3575c2:	1c3a      	adds	r2, r7, #0
  3575c4:	f05d fd00 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  3575c8:	59a3      	ldr	r3, [r4, r6]
  3575ca:	2282      	movs	r2, #130
  3575cc:	1c29      	adds	r1, r5, #0
  3575ce:	4699      	mov	r9, r3
  3575d0:	0092      	lsls	r2, r2, #2
  3575d2:	2301      	movs	r3, #1
  3575d4:	2074      	movs	r0, #116
  3575d6:	f729 ffa3 	bl	281520 <_Z11CustomAllocjPKcii>
  3575da:	4682      	mov	sl, r0
  3575dc:	f005 feb2 	bl	35d344 <_ZN5Menus8InfoHelpC1Ev>
  3575e0:	4648      	mov	r0, r9
  3575e2:	4651      	mov	r1, sl
  3575e4:	1c3a      	adds	r2, r7, #0
  3575e6:	f05d fcef 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  3575ea:	59a1      	ldr	r1, [r4, r6]
  3575ec:	2301      	movs	r3, #1
  3575ee:	4a26      	ldr	r2, [pc, #152]	(357688 <_ZN11MenuManager5setupEv+0x8b8>)
  3575f0:	4689      	mov	r9, r1
  3575f2:	2074      	movs	r0, #116
  3575f4:	1c29      	adds	r1, r5, #0
  3575f6:	f729 ff93 	bl	281520 <_Z11CustomAllocjPKcii>
  3575fa:	4682      	mov	sl, r0
  3575fc:	f005 fe5a 	bl	35d2b4 <_ZN5Menus9InfoAboutC1Ev>
  357600:	4648      	mov	r0, r9
  357602:	4651      	mov	r1, sl
  357604:	1c3a      	adds	r2, r7, #0
  357606:	f05d fcdf 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  35760a:	59a2      	ldr	r2, [r4, r6]
  35760c:	1c29      	adds	r1, r5, #0
  35760e:	2301      	movs	r3, #1
  357610:	4691      	mov	r9, r2
  357612:	2074      	movs	r0, #116
  357614:	4a1d      	ldr	r2, [pc, #116]	(35768c <_ZN11MenuManager5setupEv+0x8bc>)
  357616:	f729 ff83 	bl	281520 <_Z11CustomAllocjPKcii>
  35761a:	4682      	mov	sl, r0
  35761c:	e038      	b.n	357690 <_ZN11MenuManager5setupEv+0x8c0>
  35761e:	46c0      	nop			(mov r8, r8)
  357620:	000001e1 	.word	0x000001e1
  357624:	000001e3 	.word	0x000001e3
  357628:	000001e5 	.word	0x000001e5
  35762c:	000001e7 	.word	0x000001e7
  357630:	000001e9 	.word	0x000001e9
  357634:	fff4f830 	.word	0xfff4f830
  357638:	fff4f840 	.word	0xfff4f840
  35763c:	000001eb 	.word	0x000001eb
  357640:	fff4f850 	.word	0xfff4f850
  357644:	000001ed 	.word	0x000001ed
  357648:	fff451e8 	.word	0xfff451e8
  35764c:	fff451fc 	.word	0xfff451fc
  357650:	000001ef 	.word	0x000001ef
  357654:	fff4f860 	.word	0xfff4f860
  357658:	fff4f870 	.word	0xfff4f870
  35765c:	000001f1 	.word	0x000001f1
  357660:	000001f3 	.word	0x000001f3
  357664:	000001f5 	.word	0x000001f5
  357668:	fff4f884 	.word	0xfff4f884
  35766c:	000001ff 	.word	0x000001ff
  357670:	fff4f88c 	.word	0xfff4f88c
  357674:	fff4f8a0 	.word	0xfff4f8a0
  357678:	00000201 	.word	0x00000201
  35767c:	00000203 	.word	0x00000203
  357680:	00000205 	.word	0x00000205
  357684:	00000206 	.word	0x00000206
  357688:	00000209 	.word	0x00000209
  35768c:	0000020a 	.word	0x0000020a
  357690:	f005 fdc4 	bl	35d21c <_ZN5Menus16InfoAchievementsC1Ev>
  357694:	4648      	mov	r0, r9
  357696:	4651      	mov	r1, sl
  357698:	1c3a      	adds	r2, r7, #0
  35769a:	f05d fc95 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  35769e:	59a3      	ldr	r3, [r4, r6]
  3576a0:	1c29      	adds	r1, r5, #0
  3576a2:	4a93      	ldr	r2, [pc, #588]	(3578f0 <_ZN11MenuManager5setupEv+0xb20>)
  3576a4:	4699      	mov	r9, r3
  3576a6:	2074      	movs	r0, #116
  3576a8:	2301      	movs	r3, #1
  3576aa:	f729 ff39 	bl	281520 <_Z11CustomAllocjPKcii>
  3576ae:	4682      	mov	sl, r0
  3576b0:	f005 fd74 	bl	35d19c <_ZN5Menus14InfoStatisticsC1Ev>
  3576b4:	4648      	mov	r0, r9
  3576b6:	4651      	mov	r1, sl
  3576b8:	1c3a      	adds	r2, r7, #0
  3576ba:	f05d fc85 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  3576be:	59a1      	ldr	r1, [r4, r6]
  3576c0:	2283      	movs	r2, #131
  3576c2:	2301      	movs	r3, #1
  3576c4:	4689      	mov	r9, r1
  3576c6:	0092      	lsls	r2, r2, #2
  3576c8:	1c29      	adds	r1, r5, #0
  3576ca:	2078      	movs	r0, #120
  3576cc:	f729 ff28 	bl	281520 <_Z11CustomAllocjPKcii>
  3576d0:	4988      	ldr	r1, [pc, #544]	(3578f4 <_ZN11MenuManager5setupEv+0xb24>)
  3576d2:	4682      	mov	sl, r0
  3576d4:	4441      	add	r1, r8
  3576d6:	f005 fbc9 	bl	35ce6c <_ZN5Menus7ConfirmC1EPKc>
  3576da:	4648      	mov	r0, r9
  3576dc:	4651      	mov	r1, sl
  3576de:	1c3a      	adds	r2, r7, #0
  3576e0:	f05d fc72 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  3576e4:	59a2      	ldr	r2, [r4, r6]
  3576e6:	1c29      	adds	r1, r5, #0
  3576e8:	2301      	movs	r3, #1
  3576ea:	4691      	mov	r9, r2
  3576ec:	2074      	movs	r0, #116
  3576ee:	4a82      	ldr	r2, [pc, #520]	(3578f8 <_ZN11MenuManager5setupEv+0xb28>)
  3576f0:	f729 ff16 	bl	281520 <_Z11CustomAllocjPKcii>
  3576f4:	4682      	mov	sl, r0
  3576f6:	f006 fb9d 	bl	35de34 <_ZN5Menus11AchievementC1Ev>
  3576fa:	4648      	mov	r0, r9
  3576fc:	4651      	mov	r1, sl
  3576fe:	1c3a      	adds	r2, r7, #0
  357700:	f05d fc62 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  357704:	59a3      	ldr	r3, [r4, r6]
  357706:	1c29      	adds	r1, r5, #0
  357708:	4a7c      	ldr	r2, [pc, #496]	(3578fc <_ZN11MenuManager5setupEv+0xb2c>)
  35770a:	4699      	mov	r9, r3
  35770c:	2070      	movs	r0, #112
  35770e:	2301      	movs	r3, #1
  357710:	f729 ff06 	bl	281520 <_Z11CustomAllocjPKcii>
  357714:	4682      	mov	sl, r0
  357716:	f006 fc01 	bl	35df1c <_ZN5Menus16BlockingTutorialC1Ev>
  35771a:	4648      	mov	r0, r9
  35771c:	4651      	mov	r1, sl
  35771e:	1c3a      	adds	r2, r7, #0
  357720:	f05d fc52 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  357724:	59a1      	ldr	r1, [r4, r6]
  357726:	2301      	movs	r3, #1
  357728:	4a75      	ldr	r2, [pc, #468]	(357900 <_ZN11MenuManager5setupEv+0xb30>)
  35772a:	4689      	mov	r9, r1
  35772c:	2070      	movs	r0, #112
  35772e:	1c29      	adds	r1, r5, #0
  357730:	f729 fef6 	bl	281520 <_Z11CustomAllocjPKcii>
  357734:	4973      	ldr	r1, [pc, #460]	(357904 <_ZN11MenuManager5setupEv+0xb34>)
  357736:	4682      	mov	sl, r0
  357738:	4441      	add	r1, r8
  35773a:	f006 fbbb 	bl	35deb4 <_ZN5Menus8TutorialC1EPKc>
  35773e:	4648      	mov	r0, r9
  357740:	4651      	mov	r1, sl
  357742:	1c3a      	adds	r2, r7, #0
  357744:	f05d fc40 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  357748:	59a2      	ldr	r2, [r4, r6]
  35774a:	1c29      	adds	r1, r5, #0
  35774c:	2301      	movs	r3, #1
  35774e:	4691      	mov	r9, r2
  357750:	2284      	movs	r2, #132
  357752:	0092      	lsls	r2, r2, #2
  357754:	207c      	movs	r0, #124
  357756:	f729 fee3 	bl	281520 <_Z11CustomAllocjPKcii>
  35775a:	4682      	mov	sl, r0
  35775c:	f006 fa66 	bl	35dc2c <_ZN5Menus16InGameWeaponShopC1Ev>
  357760:	4648      	mov	r0, r9
  357762:	4651      	mov	r1, sl
  357764:	1c3a      	adds	r2, r7, #0
  357766:	f05d fc2f 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  35776a:	59a3      	ldr	r3, [r4, r6]
  35776c:	1c29      	adds	r1, r5, #0
  35776e:	4a66      	ldr	r2, [pc, #408]	(357908 <_ZN11MenuManager5setupEv+0xb38>)
  357770:	4699      	mov	r9, r3
  357772:	2078      	movs	r0, #120
  357774:	2301      	movs	r3, #1
  357776:	f729 fed3 	bl	281520 <_Z11CustomAllocjPKcii>
  35777a:	4682      	mov	sl, r0
  35777c:	f006 f9a2 	bl	35dac4 <_ZN5Menus15InGameCarRentalC1Ev>
  357780:	4648      	mov	r0, r9
  357782:	4651      	mov	r1, sl
  357784:	1c3a      	adds	r2, r7, #0
  357786:	f05d fc1f 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  35778a:	59a1      	ldr	r1, [r4, r6]
  35778c:	2301      	movs	r3, #1
  35778e:	4a5f      	ldr	r2, [pc, #380]	(35790c <_ZN11MenuManager5setupEv+0xb3c>)
  357790:	4689      	mov	r9, r1
  357792:	2078      	movs	r0, #120
  357794:	1c29      	adds	r1, r5, #0
  357796:	f729 fec3 	bl	281520 <_Z11CustomAllocjPKcii>
  35779a:	4682      	mov	sl, r0
  35779c:	f005 fc5e 	bl	35d05c <_ZN5Menus9CarRepairC1Ev>
  3577a0:	4648      	mov	r0, r9
  3577a2:	4651      	mov	r1, sl
  3577a4:	1c3a      	adds	r2, r7, #0
  3577a6:	f05d fc0f 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  3577aa:	59a2      	ldr	r2, [r4, r6]
  3577ac:	1c29      	adds	r1, r5, #0
  3577ae:	2301      	movs	r3, #1
  3577b0:	4691      	mov	r9, r2
  3577b2:	2078      	movs	r0, #120
  3577b4:	4a56      	ldr	r2, [pc, #344]	(357910 <_ZN11MenuManager5setupEv+0xb40>)
  3577b6:	f729 feb3 	bl	281520 <_Z11CustomAllocjPKcii>
  3577ba:	4682      	mov	sl, r0
  3577bc:	f005 fc26 	bl	35d00c <_ZN5Menus8CopBribeC1Ev>
  3577c0:	4648      	mov	r0, r9
  3577c2:	4651      	mov	r1, sl
  3577c4:	1c3a      	adds	r2, r7, #0
  3577c6:	f05d fbff 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  3577ca:	59a3      	ldr	r3, [r4, r6]
  3577cc:	2285      	movs	r2, #133
  3577ce:	1c29      	adds	r1, r5, #0
  3577d0:	0092      	lsls	r2, r2, #2
  3577d2:	4699      	mov	r9, r3
  3577d4:	2078      	movs	r0, #120
  3577d6:	2301      	movs	r3, #1
  3577d8:	f729 fea2 	bl	281520 <_Z11CustomAllocjPKcii>
  3577dc:	4682      	mov	sl, r0
  3577de:	f005 fb85 	bl	35ceec <_ZN5Menus8MinisaveC1Ev>
  3577e2:	4648      	mov	r0, r9
  3577e4:	4651      	mov	r1, sl
  3577e6:	1c3a      	adds	r2, r7, #0
  3577e8:	f05d fbee 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  3577ec:	1c29      	adds	r1, r5, #0
  3577ee:	4a49      	ldr	r2, [pc, #292]	(357914 <_ZN11MenuManager5setupEv+0xb44>)
  3577f0:	2301      	movs	r3, #1
  3577f2:	2070      	movs	r0, #112
  3577f4:	59a6      	ldr	r6, [r4, r6]
  3577f6:	f729 fe93 	bl	281520 <_Z11CustomAllocjPKcii>
  3577fa:	1c05      	adds	r5, r0, #0
  3577fc:	f005 fafa 	bl	35cdf4 <_ZN5Menus6SplashC1Ev>
  357800:	1c29      	adds	r1, r5, #0
  357802:	1c30      	adds	r0, r6, #0
  357804:	1c3a      	adds	r2, r7, #0
  357806:	f05d fbdf 	bl	3b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>
  35780a:	2500      	movs	r5, #0
  35780c:	2201      	movs	r2, #1
  35780e:	1c29      	adds	r1, r5, #0
  357810:	1c20      	adds	r0, r4, #0
  357812:	4252      	negs	r2, r2
  357814:	2300      	movs	r3, #0
  357816:	3501      	adds	r5, #1
  357818:	f7fd fd2c 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  35781c:	2d17      	cmp	r5, #23
  35781e:	d1f5      	bne.n	35780c <_ZN11MenuManager5setupEv+0xa3c>
  357820:	23b4      	movs	r3, #180
  357822:	58e5      	ldr	r5, [r4, r3]
  357824:	1c28      	adds	r0, r5, #0
  357826:	f059 f8c3 	bl	3b09b0 <_ZNK8RenderFX12GetFlashRootEv>
  35782a:	4a3b      	ldr	r2, [pc, #236]	(357918 <_ZN11MenuManager5setupEv+0xb48>)
  35782c:	1c01      	adds	r1, r0, #0
  35782e:	2300      	movs	r3, #0
  357830:	4442      	add	r2, r8
  357832:	1c28      	adds	r0, r5, #0
  357834:	f059 fe2e 	bl	3b1494 <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci>
  357838:	6843      	ldr	r3, [r0, #4]
  35783a:	1c06      	adds	r6, r0, #0
  35783c:	2b00      	cmp	r3, #0
  35783e:	dd1d      	ble.n	35787c <_ZN11MenuManager5setupEv+0xaac>
  357840:	4936      	ldr	r1, [pc, #216]	(35791c <_ZN11MenuManager5setupEv+0xb4c>)
  357842:	22b4      	movs	r2, #180
  357844:	46c2      	mov	sl, r8
  357846:	2500      	movs	r5, #0
  357848:	4689      	mov	r9, r1
  35784a:	4693      	mov	fp, r2
  35784c:	46a0      	mov	r8, r4
  35784e:	6833      	ldr	r3, [r6, #0]
  357850:	00aa      	lsls	r2, r5, #2
  357852:	3501      	adds	r5, #1
  357854:	58d7      	ldr	r7, [r2, r3]
  357856:	4643      	mov	r3, r8
  357858:	445b      	add	r3, fp
  35785a:	681c      	ldr	r4, [r3, #0]
  35785c:	1c20      	adds	r0, r4, #0
  35785e:	f059 f8ab 	bl	3b09b8 <_ZNK8RenderFX7GetRootEv>
  357862:	4651      	mov	r1, sl
  357864:	4449      	add	r1, r9
  357866:	1c03      	adds	r3, r0, #0
  357868:	680a      	ldr	r2, [r1, #0]
  35786a:	1c20      	adds	r0, r4, #0
  35786c:	1c39      	adds	r1, r7, #0
  35786e:	f059 f933 	bl	3b0ad8 <_ZN8RenderFX23RegisterDisplayCallbackEPN7gameswf9characterEPFvRNS0_12render_stateEPvES5_>
  357872:	6873      	ldr	r3, [r6, #4]
  357874:	429d      	cmp	r5, r3
  357876:	dbea      	blt.n	35784e <_ZN11MenuManager5setupEv+0xa7e>
  357878:	4644      	mov	r4, r8
  35787a:	46d0      	mov	r8, sl
  35787c:	1c20      	adds	r0, r4, #0
  35787e:	f7fd faa3 	bl	354dc8 <_ZN11MenuManager15hideDialogArrowEv>
  357882:	4b27      	ldr	r3, [pc, #156]	(357920 <_ZN11MenuManager5setupEv+0xb50>)
  357884:	4827      	ldr	r0, [pc, #156]	(357924 <_ZN11MenuManager5setupEv+0xb54>)
  357886:	4642      	mov	r2, r8
  357888:	58d1      	ldr	r1, [r2, r3]
  35788a:	4440      	add	r0, r8
  35788c:	f031 ff56 	bl	38973c <_ZN7gameswf27register_as_native_functionEPKcPFvRKNS_7fn_callEE>
  357890:	f7fe fb24 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  357894:	4c24      	ldr	r4, [pc, #144]	(357928 <_ZN11MenuManager5setupEv+0xb58>)
  357896:	2381      	movs	r3, #129
  357898:	2203      	movs	r2, #3
  35789a:	009b      	lsls	r3, r3, #2
  35789c:	50c2      	str	r2, [r0, r3]
  35789e:	4643      	mov	r3, r8
  3578a0:	591c      	ldr	r4, [r3, r4]
  3578a2:	9800      	ldr	r0, [sp, #0]
  3578a4:	3408      	adds	r4, #8
  3578a6:	940d      	str	r4, [sp, #52]
  3578a8:	f012 fb8a 	bl	369fc0 <_ZN9ResStreamD1Ev>
  3578ac:	9802      	ldr	r0, [sp, #8]
  3578ae:	9411      	str	r4, [sp, #68]
  3578b0:	f012 fb86 	bl	369fc0 <_ZN9ResStreamD1Ev>
  3578b4:	9a03      	ldr	r2, [sp, #12]
  3578b6:	4641      	mov	r1, r8
  3578b8:	588b      	ldr	r3, [r1, r2]
  3578ba:	491c      	ldr	r1, [pc, #112]	(35792c <_ZN11MenuManager5setupEv+0xb5c>)
  3578bc:	4469      	add	r1, sp
  3578be:	680a      	ldr	r2, [r1, #0]
  3578c0:	681b      	ldr	r3, [r3, #0]
  3578c2:	429a      	cmp	r2, r3
  3578c4:	d111      	bne.n	3578ea <_ZN11MenuManager5setupEv+0xb1a>
  3578c6:	4b1a      	ldr	r3, [pc, #104]	(357930 <_ZN11MenuManager5setupEv+0xb60>)
  3578c8:	449d      	add	sp, r3
  3578ca:	bc3c      	pop	{r2, r3, r4, r5}
  3578cc:	4690      	mov	r8, r2
  3578ce:	4699      	mov	r9, r3
  3578d0:	46a2      	mov	sl, r4
  3578d2:	46ab      	mov	fp, r5
  3578d4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3578d6:	4917      	ldr	r1, [pc, #92]	(357934 <_ZN11MenuManager5setupEv+0xb64>)
  3578d8:	9101      	str	r1, [sp, #4]
  3578da:	f7ff fae4 	bl	356ea6 <_ZN11MenuManager5setupEv+0xd6>
  3578de:	1c30      	adds	r0, r6, #0
  3578e0:	2134      	movs	r1, #52
  3578e2:	f7fe fa4d 	bl	355d80 <_ZN7gameswf5arrayIP10MenuWidgetE7reserveEi>
  3578e6:	f7ff fb97 	bl	357018 <_ZN11MenuManager5setupEv+0x248>
  3578ea:	f726 efb2 	blx	27e850 <_stack+0x1fe850>
  3578ee:	46c0      	nop			(mov r8, r8)
  3578f0:	0000020b 	.word	0x0000020b
  3578f4:	fff453bc 	.word	0xfff453bc
  3578f8:	0000020d 	.word	0x0000020d
  3578fc:	0000020e 	.word	0x0000020e
  357900:	0000020f 	.word	0x0000020f
  357904:	fff44bd4 	.word	0xfff44bd4
  357908:	00000211 	.word	0x00000211
  35790c:	00000212 	.word	0x00000212
  357910:	00000213 	.word	0x00000213
  357914:	00000215 	.word	0x00000215
  357918:	fff4f8b4 	.word	0xfff4f8b4
  35791c:	00002800 	.word	0x00002800
  357920:	000016b4 	.word	0x000016b4
  357924:	fff4f8c0 	.word	0xfff4f8c0
  357928:	00002348 	.word	0x00002348
  35792c:	00000894 	.word	0x00000894
  357930:	0000089c 	.word	0x0000089c
  357934:	fff4f7a4 	.word	0xfff4f7a4
