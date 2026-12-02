/* _ZN7DayTimeC1Ev
 * DayTime::DayTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54539
 * Address: 0x0031ef31  Size: 0xaf4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54539
 * Status: analysis listing
 */

0031ef30 <_ZN7DayTimeC1Ev>:
  31ef30:	b5f0      	push	{r4, r5, r6, r7, lr}
  31ef32:	465f      	mov	r7, fp
  31ef34:	4656      	mov	r6, sl
  31ef36:	464d      	mov	r5, r9
  31ef38:	4644      	mov	r4, r8
  31ef3a:	b4f0      	push	{r4, r5, r6, r7}
  31ef3c:	4bfa      	ldr	r3, [pc, #1000]	(31f328 <_ZN7DayTimeC1Ev+0x3f8>)
  31ef3e:	4afb      	ldr	r2, [pc, #1004]	(31f32c <_ZN7DayTimeC1Ev+0x3fc>)
  31ef40:	4cfb      	ldr	r4, [pc, #1004]	(31f330 <_ZN7DayTimeC1Ev+0x400>)
  31ef42:	447b      	add	r3, pc
  31ef44:	589a      	ldr	r2, [r3, r2]
  31ef46:	218c      	movs	r1, #140
  31ef48:	44a5      	add	sp, r4
  31ef4a:	3208      	adds	r2, #8
  31ef4c:	1c04      	adds	r4, r0, #0
  31ef4e:	6002      	str	r2, [r0, #0]
  31ef50:	0049      	lsls	r1, r1, #1
  31ef52:	2200      	movs	r2, #0
  31ef54:	5062      	str	r2, [r4, r1]
  31ef56:	218e      	movs	r1, #142
  31ef58:	0049      	lsls	r1, r1, #1
  31ef5a:	5062      	str	r2, [r4, r1]
  31ef5c:	2190      	movs	r1, #144
  31ef5e:	0049      	lsls	r1, r1, #1
  31ef60:	5062      	str	r2, [r4, r1]
  31ef62:	6342      	str	r2, [r0, #52]
  31ef64:	6382      	str	r2, [r0, #56]
  31ef66:	63c2      	str	r2, [r0, #60]
  31ef68:	2192      	movs	r1, #146
  31ef6a:	20fe      	movs	r0, #254
  31ef6c:	0580      	lsls	r0, r0, #22
  31ef6e:	0049      	lsls	r1, r1, #1
  31ef70:	4682      	mov	sl, r0
  31ef72:	6420      	str	r0, [r4, #64]
  31ef74:	6560      	str	r0, [r4, #84]
  31ef76:	6660      	str	r0, [r4, #100]
  31ef78:	5060      	str	r0, [r4, r1]
  31ef7a:	49e8      	ldr	r1, [pc, #928]	(31f31c <_ZN7DayTimeC1Ev+0x3ec>)
  31ef7c:	48e6      	ldr	r0, [pc, #920]	(31f318 <_ZN7DayTimeC1Ev+0x3e8>)
  31ef7e:	60a0      	str	r0, [r4, #8]
  31ef80:	60e1      	str	r1, [r4, #12]
  31ef82:	48e7      	ldr	r0, [pc, #924]	(31f320 <_ZN7DayTimeC1Ev+0x3f0>)
  31ef84:	49e7      	ldr	r1, [pc, #924]	(31f324 <_ZN7DayTimeC1Ev+0x3f4>)
  31ef86:	6120      	str	r0, [r4, #16]
  31ef88:	6161      	str	r1, [r4, #20]
  31ef8a:	208a      	movs	r0, #138
  31ef8c:	2100      	movs	r1, #0
  31ef8e:	0040      	lsls	r0, r0, #1
  31ef90:	5021      	str	r1, [r4, r0]
  31ef92:	2088      	movs	r0, #136
  31ef94:	0040      	lsls	r0, r0, #1
  31ef96:	5021      	str	r1, [r4, r0]
  31ef98:	64a2      	str	r2, [r4, #72]
  31ef9a:	64e2      	str	r2, [r4, #76]
  31ef9c:	6522      	str	r2, [r4, #80]
  31ef9e:	65a2      	str	r2, [r4, #88]
  31efa0:	65e2      	str	r2, [r4, #92]
  31efa2:	6622      	str	r2, [r4, #96]
  31efa4:	62e2      	str	r2, [r4, #44]
  31efa6:	4650      	mov	r0, sl
  31efa8:	2228      	movs	r2, #40
  31efaa:	54a1      	strb	r1, [r4, r2]
  31efac:	61a0      	str	r0, [r4, #24]
  31efae:	2244      	movs	r2, #68
  31efb0:	2030      	movs	r0, #48
  31efb2:	5421      	strb	r1, [r4, r0]
  31efb4:	54a1      	strb	r1, [r4, r2]
  31efb6:	2068      	movs	r0, #104
  31efb8:	2201      	movs	r2, #1
  31efba:	5422      	strb	r2, [r4, r0]
  31efbc:	2069      	movs	r0, #105
  31efbe:	5422      	strb	r2, [r4, r0]
  31efc0:	4adc      	ldr	r2, [pc, #880]	(31f334 <_ZN7DayTimeC1Ev+0x404>)
  31efc2:	7721      	strb	r1, [r4, #28]
  31efc4:	48dc      	ldr	r0, [pc, #880]	(31f338 <_ZN7DayTimeC1Ev+0x408>)
  31efc6:	589a      	ldr	r2, [r3, r2]
  31efc8:	466d      	mov	r5, sp
  31efca:	466f      	mov	r7, sp
  31efcc:	6011      	str	r1, [r2, #0]
  31efce:	6051      	str	r1, [r2, #4]
  31efd0:	6091      	str	r1, [r2, #8]
  31efd2:	60d1      	str	r1, [r2, #12]
  31efd4:	4ad9      	ldr	r2, [pc, #868]	(31f33c <_ZN7DayTimeC1Ev+0x40c>)
  31efd6:	35aa      	adds	r5, #170
  31efd8:	ae6a      	add	r6, sp, #424
  31efda:	589a      	ldr	r2, [r3, r2]
  31efdc:	35ff      	adds	r5, #255
  31efde:	37ab      	adds	r7, #171
  31efe0:	6011      	str	r1, [r2, #0]
  31efe2:	4ad7      	ldr	r2, [pc, #860]	(31f340 <_ZN7DayTimeC1Ev+0x410>)
  31efe4:	37ff      	adds	r7, #255
  31efe6:	589b      	ldr	r3, [r3, r2]
  31efe8:	4ad6      	ldr	r2, [pc, #856]	(31f344 <_ZN7DayTimeC1Ev+0x414>)
  31efea:	601a      	str	r2, [r3, #0]
  31efec:	4bd6      	ldr	r3, [pc, #856]	(31f348 <_ZN7DayTimeC1Ev+0x418>)
  31efee:	66e3      	str	r3, [r4, #108]
  31eff0:	f7ff fa0c 	bl	31e40c <_Z8FromHexaj>
  31eff4:	49d5      	ldr	r1, [pc, #852]	(31f34c <_ZN7DayTimeC1Ev+0x41c>)
  31eff6:	0a03      	lsrs	r3, r0, #8
  31eff8:	7030      	strb	r0, [r6, #0]
  31effa:	4469      	add	r1, sp
  31effc:	702b      	strb	r3, [r5, #0]
  31effe:	0c03      	lsrs	r3, r0, #16
  31f000:	0e00      	lsrs	r0, r0, #24
  31f002:	703b      	strb	r3, [r7, #0]
  31f004:	7008      	strb	r0, [r1, #0]
  31f006:	9b6a      	ldr	r3, [sp, #424]
  31f008:	2287      	movs	r2, #135
  31f00a:	0092      	lsls	r2, r2, #2
  31f00c:	446a      	add	r2, sp
  31f00e:	48d0      	ldr	r0, [pc, #832]	(31f350 <_ZN7DayTimeC1Ev+0x420>)
  31f010:	4688      	mov	r8, r1
  31f012:	4691      	mov	r9, r2
  31f014:	9387      	str	r3, [sp, #540]
  31f016:	f7ff f9f9 	bl	31e40c <_Z8FromHexaj>
  31f01a:	0a03      	lsrs	r3, r0, #8
  31f01c:	7030      	strb	r0, [r6, #0]
  31f01e:	702b      	strb	r3, [r5, #0]
  31f020:	0c03      	lsrs	r3, r0, #16
  31f022:	703b      	strb	r3, [r7, #0]
  31f024:	0e00      	lsrs	r0, r0, #24
  31f026:	4643      	mov	r3, r8
  31f028:	7018      	strb	r0, [r3, #0]
  31f02a:	2086      	movs	r0, #134
  31f02c:	9b6a      	ldr	r3, [sp, #424]
  31f02e:	0080      	lsls	r0, r0, #2
  31f030:	4468      	add	r0, sp
  31f032:	4683      	mov	fp, r0
  31f034:	48c7      	ldr	r0, [pc, #796]	(31f354 <_ZN7DayTimeC1Ev+0x424>)
  31f036:	9386      	str	r3, [sp, #536]
  31f038:	f7ff f9e8 	bl	31e40c <_Z8FromHexaj>
  31f03c:	0a03      	lsrs	r3, r0, #8
  31f03e:	7030      	strb	r0, [r6, #0]
  31f040:	4641      	mov	r1, r8
  31f042:	702b      	strb	r3, [r5, #0]
  31f044:	0c03      	lsrs	r3, r0, #16
  31f046:	0e00      	lsrs	r0, r0, #24
  31f048:	703b      	strb	r3, [r7, #0]
  31f04a:	7008      	strb	r0, [r1, #0]
  31f04c:	9b6a      	ldr	r3, [sp, #424]
  31f04e:	2285      	movs	r2, #133
  31f050:	0092      	lsls	r2, r2, #2
  31f052:	446a      	add	r2, sp
  31f054:	48c0      	ldr	r0, [pc, #768]	(31f358 <_ZN7DayTimeC1Ev+0x428>)
  31f056:	9205      	str	r2, [sp, #20]
  31f058:	9385      	str	r3, [sp, #532]
  31f05a:	f7ff f9d7 	bl	31e40c <_Z8FromHexaj>
  31f05e:	0a03      	lsrs	r3, r0, #8
  31f060:	7030      	strb	r0, [r6, #0]
  31f062:	702b      	strb	r3, [r5, #0]
  31f064:	0c03      	lsrs	r3, r0, #16
  31f066:	703b      	strb	r3, [r7, #0]
  31f068:	0e00      	lsrs	r0, r0, #24
  31f06a:	4643      	mov	r3, r8
  31f06c:	7018      	strb	r0, [r3, #0]
  31f06e:	2084      	movs	r0, #132
  31f070:	9b6a      	ldr	r3, [sp, #424]
  31f072:	0080      	lsls	r0, r0, #2
  31f074:	4468      	add	r0, sp
  31f076:	9002      	str	r0, [sp, #8]
  31f078:	2000      	movs	r0, #0
  31f07a:	9384      	str	r3, [sp, #528]
  31f07c:	f7ff f9c6 	bl	31e40c <_Z8FromHexaj>
  31f080:	0a03      	lsrs	r3, r0, #8
  31f082:	7030      	strb	r0, [r6, #0]
  31f084:	4641      	mov	r1, r8
  31f086:	702b      	strb	r3, [r5, #0]
  31f088:	0c03      	lsrs	r3, r0, #16
  31f08a:	0e00      	lsrs	r0, r0, #24
  31f08c:	703b      	strb	r3, [r7, #0]
  31f08e:	7008      	strb	r0, [r1, #0]
  31f090:	9b6a      	ldr	r3, [sp, #424]
  31f092:	2283      	movs	r2, #131
  31f094:	0092      	lsls	r2, r2, #2
  31f096:	446a      	add	r2, sp
  31f098:	48b0      	ldr	r0, [pc, #704]	(31f35c <_ZN7DayTimeC1Ev+0x42c>)
  31f09a:	9203      	str	r2, [sp, #12]
  31f09c:	9383      	str	r3, [sp, #524]
  31f09e:	f7ff f9b5 	bl	31e40c <_Z8FromHexaj>
  31f0a2:	0a03      	lsrs	r3, r0, #8
  31f0a4:	7030      	strb	r0, [r6, #0]
  31f0a6:	702b      	strb	r3, [r5, #0]
  31f0a8:	0c03      	lsrs	r3, r0, #16
  31f0aa:	703b      	strb	r3, [r7, #0]
  31f0ac:	0e00      	lsrs	r0, r0, #24
  31f0ae:	4643      	mov	r3, r8
  31f0b0:	7018      	strb	r0, [r3, #0]
  31f0b2:	2082      	movs	r0, #130
  31f0b4:	9b6a      	ldr	r3, [sp, #424]
  31f0b6:	0080      	lsls	r0, r0, #2
  31f0b8:	4468      	add	r0, sp
  31f0ba:	9004      	str	r0, [sp, #16]
  31f0bc:	48a8      	ldr	r0, [pc, #672]	(31f360 <_ZN7DayTimeC1Ev+0x430>)
  31f0be:	9382      	str	r3, [sp, #520]
  31f0c0:	f7ff f9a4 	bl	31e40c <_Z8FromHexaj>
  31f0c4:	0a03      	lsrs	r3, r0, #8
  31f0c6:	7030      	strb	r0, [r6, #0]
  31f0c8:	4641      	mov	r1, r8
  31f0ca:	702b      	strb	r3, [r5, #0]
  31f0cc:	0c03      	lsrs	r3, r0, #16
  31f0ce:	0e00      	lsrs	r0, r0, #24
  31f0d0:	703b      	strb	r3, [r7, #0]
  31f0d2:	7008      	strb	r0, [r1, #0]
  31f0d4:	9a6a      	ldr	r2, [sp, #424]
  31f0d6:	4648      	mov	r0, r9
  31f0d8:	4649      	mov	r1, r9
  31f0da:	9281      	str	r2, [sp, #516]
  31f0dc:	464a      	mov	r2, r9
  31f0de:	78d2      	ldrb	r2, [r2, #3]
  31f0e0:	ab81      	add	r3, sp, #516
  31f0e2:	9206      	str	r2, [sp, #24]
  31f0e4:	7880      	ldrb	r0, [r0, #2]
  31f0e6:	464a      	mov	r2, r9
  31f0e8:	9007      	str	r0, [sp, #28]
  31f0ea:	7849      	ldrb	r1, [r1, #1]
  31f0ec:	4658      	mov	r0, fp
  31f0ee:	9108      	str	r1, [sp, #32]
  31f0f0:	7812      	ldrb	r2, [r2, #0]
  31f0f2:	4659      	mov	r1, fp
  31f0f4:	9209      	str	r2, [sp, #36]
  31f0f6:	78c0      	ldrb	r0, [r0, #3]
  31f0f8:	465a      	mov	r2, fp
  31f0fa:	900a      	str	r0, [sp, #40]
  31f0fc:	7889      	ldrb	r1, [r1, #2]
  31f0fe:	4658      	mov	r0, fp
  31f100:	910b      	str	r1, [sp, #44]
  31f102:	7852      	ldrb	r2, [r2, #1]
  31f104:	9905      	ldr	r1, [sp, #20]
  31f106:	920c      	str	r2, [sp, #48]
  31f108:	7800      	ldrb	r0, [r0, #0]
  31f10a:	9a05      	ldr	r2, [sp, #20]
  31f10c:	900d      	str	r0, [sp, #52]
  31f10e:	78c9      	ldrb	r1, [r1, #3]
  31f110:	9805      	ldr	r0, [sp, #20]
  31f112:	910e      	str	r1, [sp, #56]
  31f114:	7892      	ldrb	r2, [r2, #2]
  31f116:	9905      	ldr	r1, [sp, #20]
  31f118:	920f      	str	r2, [sp, #60]
  31f11a:	7840      	ldrb	r0, [r0, #1]
  31f11c:	9010      	str	r0, [sp, #64]
  31f11e:	7809      	ldrb	r1, [r1, #0]
  31f120:	9111      	str	r1, [sp, #68]
  31f122:	9a02      	ldr	r2, [sp, #8]
  31f124:	9802      	ldr	r0, [sp, #8]
  31f126:	9902      	ldr	r1, [sp, #8]
  31f128:	78d2      	ldrb	r2, [r2, #3]
  31f12a:	9212      	str	r2, [sp, #72]
  31f12c:	7880      	ldrb	r0, [r0, #2]
  31f12e:	9a02      	ldr	r2, [sp, #8]
  31f130:	9013      	str	r0, [sp, #76]
  31f132:	7849      	ldrb	r1, [r1, #1]
  31f134:	9803      	ldr	r0, [sp, #12]
  31f136:	9114      	str	r1, [sp, #80]
  31f138:	7812      	ldrb	r2, [r2, #0]
  31f13a:	9903      	ldr	r1, [sp, #12]
  31f13c:	9215      	str	r2, [sp, #84]
  31f13e:	78c0      	ldrb	r0, [r0, #3]
  31f140:	9a03      	ldr	r2, [sp, #12]
  31f142:	9016      	str	r0, [sp, #88]
  31f144:	7889      	ldrb	r1, [r1, #2]
  31f146:	9803      	ldr	r0, [sp, #12]
  31f148:	9117      	str	r1, [sp, #92]
  31f14a:	7852      	ldrb	r2, [r2, #1]
  31f14c:	9904      	ldr	r1, [sp, #16]
  31f14e:	9218      	str	r2, [sp, #96]
  31f150:	7800      	ldrb	r0, [r0, #0]
  31f152:	9a04      	ldr	r2, [sp, #16]
  31f154:	9019      	str	r0, [sp, #100]
  31f156:	78c9      	ldrb	r1, [r1, #3]
  31f158:	9804      	ldr	r0, [sp, #16]
  31f15a:	911a      	str	r1, [sp, #104]
  31f15c:	7892      	ldrb	r2, [r2, #2]
  31f15e:	9904      	ldr	r1, [sp, #16]
  31f160:	921b      	str	r2, [sp, #108]
  31f162:	7840      	ldrb	r0, [r0, #1]
  31f164:	901c      	str	r0, [sp, #112]
  31f166:	7809      	ldrb	r1, [r1, #0]
  31f168:	911d      	str	r1, [sp, #116]
  31f16a:	78da      	ldrb	r2, [r3, #3]
  31f16c:	921e      	str	r2, [sp, #120]
  31f16e:	7898      	ldrb	r0, [r3, #2]
  31f170:	901f      	str	r0, [sp, #124]
  31f172:	7859      	ldrb	r1, [r3, #1]
  31f174:	487b      	ldr	r0, [pc, #492]	(31f364 <_ZN7DayTimeC1Ev+0x434>)
  31f176:	9120      	str	r1, [sp, #128]
  31f178:	781b      	ldrb	r3, [r3, #0]
  31f17a:	9321      	str	r3, [sp, #132]
  31f17c:	f7ff f946 	bl	31e40c <_Z8FromHexaj>
  31f180:	0a03      	lsrs	r3, r0, #8
  31f182:	7030      	strb	r0, [r6, #0]
  31f184:	702b      	strb	r3, [r5, #0]
  31f186:	0c03      	lsrs	r3, r0, #16
  31f188:	703b      	strb	r3, [r7, #0]
  31f18a:	2380      	movs	r3, #128
  31f18c:	4642      	mov	r2, r8
  31f18e:	0e00      	lsrs	r0, r0, #24
  31f190:	009b      	lsls	r3, r3, #2
  31f192:	7010      	strb	r0, [r2, #0]
  31f194:	446b      	add	r3, sp
  31f196:	4699      	mov	r9, r3
  31f198:	9b6a      	ldr	r3, [sp, #424]
  31f19a:	4873      	ldr	r0, [pc, #460]	(31f368 <_ZN7DayTimeC1Ev+0x438>)
  31f19c:	9380      	str	r3, [sp, #512]
  31f19e:	f7ff f935 	bl	31e40c <_Z8FromHexaj>
  31f1a2:	0a03      	lsrs	r3, r0, #8
  31f1a4:	7030      	strb	r0, [r6, #0]
  31f1a6:	4641      	mov	r1, r8
  31f1a8:	702b      	strb	r3, [r5, #0]
  31f1aa:	0c03      	lsrs	r3, r0, #16
  31f1ac:	0e00      	lsrs	r0, r0, #24
  31f1ae:	703b      	strb	r3, [r7, #0]
  31f1b0:	7008      	strb	r0, [r1, #0]
  31f1b2:	9b6a      	ldr	r3, [sp, #424]
  31f1b4:	22fe      	movs	r2, #254
  31f1b6:	0052      	lsls	r2, r2, #1
  31f1b8:	446a      	add	r2, sp
  31f1ba:	486c      	ldr	r0, [pc, #432]	(31f36c <_ZN7DayTimeC1Ev+0x43c>)
  31f1bc:	4693      	mov	fp, r2
  31f1be:	937f      	str	r3, [sp, #508]
  31f1c0:	f7ff f924 	bl	31e40c <_Z8FromHexaj>
  31f1c4:	0a03      	lsrs	r3, r0, #8
  31f1c6:	7030      	strb	r0, [r6, #0]
  31f1c8:	702b      	strb	r3, [r5, #0]
  31f1ca:	0c03      	lsrs	r3, r0, #16
  31f1cc:	703b      	strb	r3, [r7, #0]
  31f1ce:	0e00      	lsrs	r0, r0, #24
  31f1d0:	4643      	mov	r3, r8
  31f1d2:	7018      	strb	r0, [r3, #0]
  31f1d4:	4668      	mov	r0, sp
  31f1d6:	9b6a      	ldr	r3, [sp, #424]
  31f1d8:	30f9      	adds	r0, #249
  31f1da:	30ff      	adds	r0, #255
  31f1dc:	9005      	str	r0, [sp, #20]
  31f1de:	4864      	ldr	r0, [pc, #400]	(31f370 <_ZN7DayTimeC1Ev+0x440>)
  31f1e0:	937e      	str	r3, [sp, #504]
  31f1e2:	f7ff f913 	bl	31e40c <_Z8FromHexaj>
  31f1e6:	0a03      	lsrs	r3, r0, #8
  31f1e8:	7030      	strb	r0, [r6, #0]
  31f1ea:	4641      	mov	r1, r8
  31f1ec:	702b      	strb	r3, [r5, #0]
  31f1ee:	0c03      	lsrs	r3, r0, #16
  31f1f0:	0e00      	lsrs	r0, r0, #24
  31f1f2:	703b      	strb	r3, [r7, #0]
  31f1f4:	7008      	strb	r0, [r1, #0]
  31f1f6:	9b6a      	ldr	r3, [sp, #424]
  31f1f8:	466a      	mov	r2, sp
  31f1fa:	32f5      	adds	r2, #245
  31f1fc:	32ff      	adds	r2, #255
  31f1fe:	2000      	movs	r0, #0
  31f200:	9202      	str	r2, [sp, #8]
  31f202:	937d      	str	r3, [sp, #500]
  31f204:	f7ff f902 	bl	31e40c <_Z8FromHexaj>
  31f208:	0a03      	lsrs	r3, r0, #8
  31f20a:	7030      	strb	r0, [r6, #0]
  31f20c:	702b      	strb	r3, [r5, #0]
  31f20e:	0c03      	lsrs	r3, r0, #16
  31f210:	703b      	strb	r3, [r7, #0]
  31f212:	0e00      	lsrs	r0, r0, #24
  31f214:	4643      	mov	r3, r8
  31f216:	7018      	strb	r0, [r3, #0]
  31f218:	4668      	mov	r0, sp
  31f21a:	30f1      	adds	r0, #241
  31f21c:	9b6a      	ldr	r3, [sp, #424]
  31f21e:	30ff      	adds	r0, #255
  31f220:	9003      	str	r0, [sp, #12]
  31f222:	2001      	movs	r0, #1
  31f224:	4240      	negs	r0, r0
  31f226:	937c      	str	r3, [sp, #496]
  31f228:	f7ff f8f0 	bl	31e40c <_Z8FromHexaj>
  31f22c:	0a03      	lsrs	r3, r0, #8
  31f22e:	7030      	strb	r0, [r6, #0]
  31f230:	4641      	mov	r1, r8
  31f232:	702b      	strb	r3, [r5, #0]
  31f234:	0c03      	lsrs	r3, r0, #16
  31f236:	0e00      	lsrs	r0, r0, #24
  31f238:	703b      	strb	r3, [r7, #0]
  31f23a:	7008      	strb	r0, [r1, #0]
  31f23c:	9b6a      	ldr	r3, [sp, #424]
  31f23e:	466a      	mov	r2, sp
  31f240:	32ed      	adds	r2, #237
  31f242:	32ff      	adds	r2, #255
  31f244:	484b      	ldr	r0, [pc, #300]	(31f374 <_ZN7DayTimeC1Ev+0x444>)
  31f246:	9204      	str	r2, [sp, #16]
  31f248:	937b      	str	r3, [sp, #492]
  31f24a:	f7ff f8df 	bl	31e40c <_Z8FromHexaj>
  31f24e:	0a03      	lsrs	r3, r0, #8
  31f250:	7030      	strb	r0, [r6, #0]
  31f252:	702b      	strb	r3, [r5, #0]
  31f254:	0c03      	lsrs	r3, r0, #16
  31f256:	703b      	strb	r3, [r7, #0]
  31f258:	0e00      	lsrs	r0, r0, #24
  31f25a:	4643      	mov	r3, r8
  31f25c:	7018      	strb	r0, [r3, #0]
  31f25e:	9a6a      	ldr	r2, [sp, #424]
  31f260:	4648      	mov	r0, r9
  31f262:	4649      	mov	r1, r9
  31f264:	927a      	str	r2, [sp, #488]
  31f266:	78c0      	ldrb	r0, [r0, #3]
  31f268:	464a      	mov	r2, r9
  31f26a:	ab7a      	add	r3, sp, #488
  31f26c:	9022      	str	r0, [sp, #136]
  31f26e:	7889      	ldrb	r1, [r1, #2]
  31f270:	4648      	mov	r0, r9
  31f272:	9123      	str	r1, [sp, #140]
  31f274:	7852      	ldrb	r2, [r2, #1]
  31f276:	4659      	mov	r1, fp
  31f278:	9224      	str	r2, [sp, #144]
  31f27a:	7800      	ldrb	r0, [r0, #0]
  31f27c:	465a      	mov	r2, fp
  31f27e:	9025      	str	r0, [sp, #148]
  31f280:	78c9      	ldrb	r1, [r1, #3]
  31f282:	4658      	mov	r0, fp
  31f284:	9126      	str	r1, [sp, #152]
  31f286:	7892      	ldrb	r2, [r2, #2]
  31f288:	4659      	mov	r1, fp
  31f28a:	9227      	str	r2, [sp, #156]
  31f28c:	7840      	ldrb	r0, [r0, #1]
  31f28e:	9a05      	ldr	r2, [sp, #20]
  31f290:	9028      	str	r0, [sp, #160]
  31f292:	7809      	ldrb	r1, [r1, #0]
  31f294:	9805      	ldr	r0, [sp, #20]
  31f296:	9129      	str	r1, [sp, #164]
  31f298:	78d2      	ldrb	r2, [r2, #3]
  31f29a:	9905      	ldr	r1, [sp, #20]
  31f29c:	922a      	str	r2, [sp, #168]
  31f29e:	7880      	ldrb	r0, [r0, #2]
  31f2a0:	9a05      	ldr	r2, [sp, #20]
  31f2a2:	902b      	str	r0, [sp, #172]
  31f2a4:	7849      	ldrb	r1, [r1, #1]
  31f2a6:	912c      	str	r1, [sp, #176]
  31f2a8:	7812      	ldrb	r2, [r2, #0]
  31f2aa:	922d      	str	r2, [sp, #180]
  31f2ac:	9802      	ldr	r0, [sp, #8]
  31f2ae:	9902      	ldr	r1, [sp, #8]
  31f2b0:	9a02      	ldr	r2, [sp, #8]
  31f2b2:	78c0      	ldrb	r0, [r0, #3]
  31f2b4:	902e      	str	r0, [sp, #184]
  31f2b6:	7889      	ldrb	r1, [r1, #2]
  31f2b8:	9802      	ldr	r0, [sp, #8]
  31f2ba:	912f      	str	r1, [sp, #188]
  31f2bc:	7852      	ldrb	r2, [r2, #1]
  31f2be:	9903      	ldr	r1, [sp, #12]
  31f2c0:	9230      	str	r2, [sp, #192]
  31f2c2:	7800      	ldrb	r0, [r0, #0]
  31f2c4:	9a03      	ldr	r2, [sp, #12]
  31f2c6:	9031      	str	r0, [sp, #196]
  31f2c8:	78c9      	ldrb	r1, [r1, #3]
  31f2ca:	9803      	ldr	r0, [sp, #12]
  31f2cc:	9132      	str	r1, [sp, #200]
  31f2ce:	7892      	ldrb	r2, [r2, #2]
  31f2d0:	9903      	ldr	r1, [sp, #12]
  31f2d2:	9233      	str	r2, [sp, #204]
  31f2d4:	7840      	ldrb	r0, [r0, #1]
  31f2d6:	9a04      	ldr	r2, [sp, #16]
  31f2d8:	9034      	str	r0, [sp, #208]
  31f2da:	7809      	ldrb	r1, [r1, #0]
  31f2dc:	9804      	ldr	r0, [sp, #16]
  31f2de:	9135      	str	r1, [sp, #212]
  31f2e0:	78d2      	ldrb	r2, [r2, #3]
  31f2e2:	9904      	ldr	r1, [sp, #16]
  31f2e4:	9236      	str	r2, [sp, #216]
  31f2e6:	7880      	ldrb	r0, [r0, #2]
  31f2e8:	9a04      	ldr	r2, [sp, #16]
  31f2ea:	9037      	str	r0, [sp, #220]
  31f2ec:	7849      	ldrb	r1, [r1, #1]
  31f2ee:	9138      	str	r1, [sp, #224]
  31f2f0:	7812      	ldrb	r2, [r2, #0]
  31f2f2:	9239      	str	r2, [sp, #228]
  31f2f4:	78d8      	ldrb	r0, [r3, #3]
  31f2f6:	903a      	str	r0, [sp, #232]
  31f2f8:	7899      	ldrb	r1, [r3, #2]
  31f2fa:	481f      	ldr	r0, [pc, #124]	(31f378 <_ZN7DayTimeC1Ev+0x448>)
  31f2fc:	913b      	str	r1, [sp, #236]
  31f2fe:	785a      	ldrb	r2, [r3, #1]
  31f300:	923c      	str	r2, [sp, #240]
  31f302:	781b      	ldrb	r3, [r3, #0]
  31f304:	933d      	str	r3, [sp, #244]
  31f306:	f7ff f881 	bl	31e40c <_Z8FromHexaj>
  31f30a:	0a03      	lsrs	r3, r0, #8
  31f30c:	7030      	strb	r0, [r6, #0]
  31f30e:	702b      	strb	r3, [r5, #0]
  31f310:	0c03      	lsrs	r3, r0, #16
  31f312:	703b      	strb	r3, [r7, #0]
  31f314:	e032      	b.n	31f37c <_ZN7DayTimeC1Ev+0x44c>
  31f316:	46c0      	nop			(mov r8, r8)
  31f318:	02932e00 	.word	0x02932e00
  31f31c:	00000000 	.word	0x00000000
  31f320:	02932dff 	.word	0x02932dff
  31f324:	00000000 	.word	0x00000000
  31f328:	00354c42 	.word	0x00354c42
  31f32c:	00000abc 	.word	0x00000abc
  31f330:	fffffddc 	.word	0xfffffddc
  31f334:	000033b4 	.word	0x000033b4
  31f338:	ffa581be 	.word	0xffa581be
  31f33c:	000026e0 	.word	0x000026e0
  31f340:	000005dc 	.word	0x000005dc
  31f344:	40400000 	.word	0x40400000
  31f348:	c2dc0000 	.word	0xc2dc0000
  31f34c:	000001ab 	.word	0x000001ab
  31f350:	ffb08787 	.word	0xffb08787
  31f354:	fff9cbaf 	.word	0xfff9cbaf
  31f358:	fff2e6b6 	.word	0xfff2e6b6
  31f35c:	ffbd9fa2 	.word	0xffbd9fa2
  31f360:	fff5bcbc 	.word	0xfff5bcbc
  31f364:	ff3b4fa3 	.word	0xff3b4fa3
  31f368:	ff8ac5dd 	.word	0xff8ac5dd
  31f36c:	92fadfcd 	.word	0x92fadfcd
  31f370:	96f6e7e7 	.word	0x96f6e7e7
  31f374:	ffedffff 	.word	0xffedffff
  31f378:	ff544769 	.word	0xff544769
  31f37c:	0e00      	lsrs	r0, r0, #24
  31f37e:	4643      	mov	r3, r8
  31f380:	7018      	strb	r0, [r3, #0]
  31f382:	20f2      	movs	r0, #242
  31f384:	9b6a      	ldr	r3, [sp, #424]
  31f386:	0040      	lsls	r0, r0, #1
  31f388:	4468      	add	r0, sp
  31f38a:	4681      	mov	r9, r0
  31f38c:	48fd      	ldr	r0, [pc, #1012]	(31f784 <_ZN7DayTimeC1Ev+0x854>)
  31f38e:	9379      	str	r3, [sp, #484]
  31f390:	f7ff f83c 	bl	31e40c <_Z8FromHexaj>
  31f394:	0a03      	lsrs	r3, r0, #8
  31f396:	7030      	strb	r0, [r6, #0]
  31f398:	4641      	mov	r1, r8
  31f39a:	702b      	strb	r3, [r5, #0]
  31f39c:	0c03      	lsrs	r3, r0, #16
  31f39e:	0e00      	lsrs	r0, r0, #24
  31f3a0:	703b      	strb	r3, [r7, #0]
  31f3a2:	7008      	strb	r0, [r1, #0]
  31f3a4:	9b6a      	ldr	r3, [sp, #424]
  31f3a6:	22f0      	movs	r2, #240
  31f3a8:	0052      	lsls	r2, r2, #1
  31f3aa:	446a      	add	r2, sp
  31f3ac:	48f6      	ldr	r0, [pc, #984]	(31f788 <_ZN7DayTimeC1Ev+0x858>)
  31f3ae:	4693      	mov	fp, r2
  31f3b0:	9378      	str	r3, [sp, #480]
  31f3b2:	f7ff f82b 	bl	31e40c <_Z8FromHexaj>
  31f3b6:	0a03      	lsrs	r3, r0, #8
  31f3b8:	7030      	strb	r0, [r6, #0]
  31f3ba:	702b      	strb	r3, [r5, #0]
  31f3bc:	0c03      	lsrs	r3, r0, #16
  31f3be:	703b      	strb	r3, [r7, #0]
  31f3c0:	0e00      	lsrs	r0, r0, #24
  31f3c2:	4643      	mov	r3, r8
  31f3c4:	7018      	strb	r0, [r3, #0]
  31f3c6:	4668      	mov	r0, sp
  31f3c8:	9b6a      	ldr	r3, [sp, #424]
  31f3ca:	30dd      	adds	r0, #221
  31f3cc:	30ff      	adds	r0, #255
  31f3ce:	9005      	str	r0, [sp, #20]
  31f3d0:	48ee      	ldr	r0, [pc, #952]	(31f78c <_ZN7DayTimeC1Ev+0x85c>)
  31f3d2:	9377      	str	r3, [sp, #476]
  31f3d4:	f7ff f81a 	bl	31e40c <_Z8FromHexaj>
  31f3d8:	0a03      	lsrs	r3, r0, #8
  31f3da:	7030      	strb	r0, [r6, #0]
  31f3dc:	4641      	mov	r1, r8
  31f3de:	702b      	strb	r3, [r5, #0]
  31f3e0:	0c03      	lsrs	r3, r0, #16
  31f3e2:	0e00      	lsrs	r0, r0, #24
  31f3e4:	703b      	strb	r3, [r7, #0]
  31f3e6:	7008      	strb	r0, [r1, #0]
  31f3e8:	9b6a      	ldr	r3, [sp, #424]
  31f3ea:	466a      	mov	r2, sp
  31f3ec:	32d9      	adds	r2, #217
  31f3ee:	32ff      	adds	r2, #255
  31f3f0:	2000      	movs	r0, #0
  31f3f2:	9202      	str	r2, [sp, #8]
  31f3f4:	9376      	str	r3, [sp, #472]
  31f3f6:	f7ff f809 	bl	31e40c <_Z8FromHexaj>
  31f3fa:	0a03      	lsrs	r3, r0, #8
  31f3fc:	7030      	strb	r0, [r6, #0]
  31f3fe:	702b      	strb	r3, [r5, #0]
  31f400:	0c03      	lsrs	r3, r0, #16
  31f402:	703b      	strb	r3, [r7, #0]
  31f404:	0e00      	lsrs	r0, r0, #24
  31f406:	4643      	mov	r3, r8
  31f408:	7018      	strb	r0, [r3, #0]
  31f40a:	4668      	mov	r0, sp
  31f40c:	9b6a      	ldr	r3, [sp, #424]
  31f40e:	30d5      	adds	r0, #213
  31f410:	30ff      	adds	r0, #255
  31f412:	9003      	str	r0, [sp, #12]
  31f414:	48de      	ldr	r0, [pc, #888]	(31f790 <_ZN7DayTimeC1Ev+0x860>)
  31f416:	9375      	str	r3, [sp, #468]
  31f418:	f7fe fff8 	bl	31e40c <_Z8FromHexaj>
  31f41c:	0a03      	lsrs	r3, r0, #8
  31f41e:	7030      	strb	r0, [r6, #0]
  31f420:	4641      	mov	r1, r8
  31f422:	702b      	strb	r3, [r5, #0]
  31f424:	0c03      	lsrs	r3, r0, #16
  31f426:	0e00      	lsrs	r0, r0, #24
  31f428:	703b      	strb	r3, [r7, #0]
  31f42a:	7008      	strb	r0, [r1, #0]
  31f42c:	9b6a      	ldr	r3, [sp, #424]
  31f42e:	466a      	mov	r2, sp
  31f430:	32d1      	adds	r2, #209
  31f432:	32ff      	adds	r2, #255
  31f434:	48d7      	ldr	r0, [pc, #860]	(31f794 <_ZN7DayTimeC1Ev+0x864>)
  31f436:	9204      	str	r2, [sp, #16]
  31f438:	9374      	str	r3, [sp, #464]
  31f43a:	f7fe ffe7 	bl	31e40c <_Z8FromHexaj>
  31f43e:	0a03      	lsrs	r3, r0, #8
  31f440:	7030      	strb	r0, [r6, #0]
  31f442:	702b      	strb	r3, [r5, #0]
  31f444:	0c03      	lsrs	r3, r0, #16
  31f446:	703b      	strb	r3, [r7, #0]
  31f448:	0e00      	lsrs	r0, r0, #24
  31f44a:	4643      	mov	r3, r8
  31f44c:	7018      	strb	r0, [r3, #0]
  31f44e:	9a6a      	ldr	r2, [sp, #424]
  31f450:	4648      	mov	r0, r9
  31f452:	4649      	mov	r1, r9
  31f454:	9273      	str	r2, [sp, #460]
  31f456:	78c0      	ldrb	r0, [r0, #3]
  31f458:	464a      	mov	r2, r9
  31f45a:	ab73      	add	r3, sp, #460
  31f45c:	903e      	str	r0, [sp, #248]
  31f45e:	7889      	ldrb	r1, [r1, #2]
  31f460:	4648      	mov	r0, r9
  31f462:	913f      	str	r1, [sp, #252]
  31f464:	7852      	ldrb	r2, [r2, #1]
  31f466:	4659      	mov	r1, fp
  31f468:	9240      	str	r2, [sp, #256]
  31f46a:	7800      	ldrb	r0, [r0, #0]
  31f46c:	465a      	mov	r2, fp
  31f46e:	9041      	str	r0, [sp, #260]
  31f470:	78c9      	ldrb	r1, [r1, #3]
  31f472:	4658      	mov	r0, fp
  31f474:	9142      	str	r1, [sp, #264]
  31f476:	7892      	ldrb	r2, [r2, #2]
  31f478:	4659      	mov	r1, fp
  31f47a:	9243      	str	r2, [sp, #268]
  31f47c:	7840      	ldrb	r0, [r0, #1]
  31f47e:	9a05      	ldr	r2, [sp, #20]
  31f480:	9044      	str	r0, [sp, #272]
  31f482:	7809      	ldrb	r1, [r1, #0]
  31f484:	9805      	ldr	r0, [sp, #20]
  31f486:	9145      	str	r1, [sp, #276]
  31f488:	78d2      	ldrb	r2, [r2, #3]
  31f48a:	9905      	ldr	r1, [sp, #20]
  31f48c:	9246      	str	r2, [sp, #280]
  31f48e:	7880      	ldrb	r0, [r0, #2]
  31f490:	9a05      	ldr	r2, [sp, #20]
  31f492:	9047      	str	r0, [sp, #284]
  31f494:	7849      	ldrb	r1, [r1, #1]
  31f496:	9148      	str	r1, [sp, #288]
  31f498:	7812      	ldrb	r2, [r2, #0]
  31f49a:	9249      	str	r2, [sp, #292]
  31f49c:	9802      	ldr	r0, [sp, #8]
  31f49e:	9902      	ldr	r1, [sp, #8]
  31f4a0:	9a02      	ldr	r2, [sp, #8]
  31f4a2:	78c0      	ldrb	r0, [r0, #3]
  31f4a4:	904a      	str	r0, [sp, #296]
  31f4a6:	7889      	ldrb	r1, [r1, #2]
  31f4a8:	9802      	ldr	r0, [sp, #8]
  31f4aa:	914b      	str	r1, [sp, #300]
  31f4ac:	7852      	ldrb	r2, [r2, #1]
  31f4ae:	9903      	ldr	r1, [sp, #12]
  31f4b0:	924c      	str	r2, [sp, #304]
  31f4b2:	7800      	ldrb	r0, [r0, #0]
  31f4b4:	9a03      	ldr	r2, [sp, #12]
  31f4b6:	904d      	str	r0, [sp, #308]
  31f4b8:	78c9      	ldrb	r1, [r1, #3]
  31f4ba:	9803      	ldr	r0, [sp, #12]
  31f4bc:	914e      	str	r1, [sp, #312]
  31f4be:	7892      	ldrb	r2, [r2, #2]
  31f4c0:	9903      	ldr	r1, [sp, #12]
  31f4c2:	924f      	str	r2, [sp, #316]
  31f4c4:	7840      	ldrb	r0, [r0, #1]
  31f4c6:	9a04      	ldr	r2, [sp, #16]
  31f4c8:	9050      	str	r0, [sp, #320]
  31f4ca:	7809      	ldrb	r1, [r1, #0]
  31f4cc:	9804      	ldr	r0, [sp, #16]
  31f4ce:	9151      	str	r1, [sp, #324]
  31f4d0:	78d2      	ldrb	r2, [r2, #3]
  31f4d2:	9904      	ldr	r1, [sp, #16]
  31f4d4:	9252      	str	r2, [sp, #328]
  31f4d6:	7880      	ldrb	r0, [r0, #2]
  31f4d8:	9a04      	ldr	r2, [sp, #16]
  31f4da:	9053      	str	r0, [sp, #332]
  31f4dc:	7849      	ldrb	r1, [r1, #1]
  31f4de:	9154      	str	r1, [sp, #336]
  31f4e0:	7812      	ldrb	r2, [r2, #0]
  31f4e2:	9255      	str	r2, [sp, #340]
  31f4e4:	78d8      	ldrb	r0, [r3, #3]
  31f4e6:	9056      	str	r0, [sp, #344]
  31f4e8:	7899      	ldrb	r1, [r3, #2]
  31f4ea:	48ab      	ldr	r0, [pc, #684]	(31f798 <_ZN7DayTimeC1Ev+0x868>)
  31f4ec:	9157      	str	r1, [sp, #348]
  31f4ee:	785a      	ldrb	r2, [r3, #1]
  31f4f0:	9258      	str	r2, [sp, #352]
  31f4f2:	781b      	ldrb	r3, [r3, #0]
  31f4f4:	9359      	str	r3, [sp, #356]
  31f4f6:	f7fe ff89 	bl	31e40c <_Z8FromHexaj>
  31f4fa:	0a03      	lsrs	r3, r0, #8
  31f4fc:	7030      	strb	r0, [r6, #0]
  31f4fe:	702b      	strb	r3, [r5, #0]
  31f500:	0c03      	lsrs	r3, r0, #16
  31f502:	703b      	strb	r3, [r7, #0]
  31f504:	0e00      	lsrs	r0, r0, #24
  31f506:	4643      	mov	r3, r8
  31f508:	7018      	strb	r0, [r3, #0]
  31f50a:	4668      	mov	r0, sp
  31f50c:	9b6a      	ldr	r3, [sp, #424]
  31f50e:	30c9      	adds	r0, #201
  31f510:	30ff      	adds	r0, #255
  31f512:	9005      	str	r0, [sp, #20]
  31f514:	48a1      	ldr	r0, [pc, #644]	(31f79c <_ZN7DayTimeC1Ev+0x86c>)
  31f516:	9372      	str	r3, [sp, #456]
  31f518:	f7fe ff78 	bl	31e40c <_Z8FromHexaj>
  31f51c:	0a03      	lsrs	r3, r0, #8
  31f51e:	7030      	strb	r0, [r6, #0]
  31f520:	4641      	mov	r1, r8
  31f522:	702b      	strb	r3, [r5, #0]
  31f524:	0c03      	lsrs	r3, r0, #16
  31f526:	0e00      	lsrs	r0, r0, #24
  31f528:	703b      	strb	r3, [r7, #0]
  31f52a:	7008      	strb	r0, [r1, #0]
  31f52c:	9b6a      	ldr	r3, [sp, #424]
  31f52e:	22e2      	movs	r2, #226
  31f530:	0052      	lsls	r2, r2, #1
  31f532:	446a      	add	r2, sp
  31f534:	489a      	ldr	r0, [pc, #616]	(31f7a0 <_ZN7DayTimeC1Ev+0x870>)
  31f536:	4691      	mov	r9, r2
  31f538:	9371      	str	r3, [sp, #452]
  31f53a:	f7fe ff67 	bl	31e40c <_Z8FromHexaj>
  31f53e:	0a03      	lsrs	r3, r0, #8
  31f540:	7030      	strb	r0, [r6, #0]
  31f542:	702b      	strb	r3, [r5, #0]
  31f544:	0c03      	lsrs	r3, r0, #16
  31f546:	703b      	strb	r3, [r7, #0]
  31f548:	0e00      	lsrs	r0, r0, #24
  31f54a:	4643      	mov	r3, r8
  31f54c:	7018      	strb	r0, [r3, #0]
  31f54e:	20e0      	movs	r0, #224
  31f550:	9b6a      	ldr	r3, [sp, #424]
  31f552:	0040      	lsls	r0, r0, #1
  31f554:	4468      	add	r0, sp
  31f556:	4683      	mov	fp, r0
  31f558:	4892      	ldr	r0, [pc, #584]	(31f7a4 <_ZN7DayTimeC1Ev+0x874>)
  31f55a:	9370      	str	r3, [sp, #448]
  31f55c:	f7fe ff56 	bl	31e40c <_Z8FromHexaj>
  31f560:	0a03      	lsrs	r3, r0, #8
  31f562:	7030      	strb	r0, [r6, #0]
  31f564:	4641      	mov	r1, r8
  31f566:	702b      	strb	r3, [r5, #0]
  31f568:	0c03      	lsrs	r3, r0, #16
  31f56a:	0e00      	lsrs	r0, r0, #24
  31f56c:	703b      	strb	r3, [r7, #0]
  31f56e:	7008      	strb	r0, [r1, #0]
  31f570:	9b6a      	ldr	r3, [sp, #424]
  31f572:	466a      	mov	r2, sp
  31f574:	32bd      	adds	r2, #189
  31f576:	32ff      	adds	r2, #255
  31f578:	2000      	movs	r0, #0
  31f57a:	9202      	str	r2, [sp, #8]
  31f57c:	936f      	str	r3, [sp, #444]
  31f57e:	f7fe ff45 	bl	31e40c <_Z8FromHexaj>
  31f582:	0a03      	lsrs	r3, r0, #8
  31f584:	7030      	strb	r0, [r6, #0]
  31f586:	702b      	strb	r3, [r5, #0]
  31f588:	0c03      	lsrs	r3, r0, #16
  31f58a:	703b      	strb	r3, [r7, #0]
  31f58c:	0e00      	lsrs	r0, r0, #24
  31f58e:	4643      	mov	r3, r8
  31f590:	7018      	strb	r0, [r3, #0]
  31f592:	4668      	mov	r0, sp
  31f594:	9b6a      	ldr	r3, [sp, #424]
  31f596:	30b9      	adds	r0, #185
  31f598:	30ff      	adds	r0, #255
  31f59a:	9003      	str	r0, [sp, #12]
  31f59c:	4882      	ldr	r0, [pc, #520]	(31f7a8 <_ZN7DayTimeC1Ev+0x878>)
  31f59e:	936e      	str	r3, [sp, #440]
  31f5a0:	f7fe ff34 	bl	31e40c <_Z8FromHexaj>
  31f5a4:	0a03      	lsrs	r3, r0, #8
  31f5a6:	7030      	strb	r0, [r6, #0]
  31f5a8:	4641      	mov	r1, r8
  31f5aa:	702b      	strb	r3, [r5, #0]
  31f5ac:	0c03      	lsrs	r3, r0, #16
  31f5ae:	0e00      	lsrs	r0, r0, #24
  31f5b0:	703b      	strb	r3, [r7, #0]
  31f5b2:	7008      	strb	r0, [r1, #0]
  31f5b4:	9b6a      	ldr	r3, [sp, #424]
  31f5b6:	466a      	mov	r2, sp
  31f5b8:	32b5      	adds	r2, #181
  31f5ba:	32ff      	adds	r2, #255
  31f5bc:	487b      	ldr	r0, [pc, #492]	(31f7ac <_ZN7DayTimeC1Ev+0x87c>)
  31f5be:	9204      	str	r2, [sp, #16]
  31f5c0:	936d      	str	r3, [sp, #436]
  31f5c2:	f7fe ff23 	bl	31e40c <_Z8FromHexaj>
  31f5c6:	0a03      	lsrs	r3, r0, #8
  31f5c8:	7030      	strb	r0, [r6, #0]
  31f5ca:	702b      	strb	r3, [r5, #0]
  31f5cc:	0c03      	lsrs	r3, r0, #16
  31f5ce:	703b      	strb	r3, [r7, #0]
  31f5d0:	0e00      	lsrs	r0, r0, #24
  31f5d2:	4643      	mov	r3, r8
  31f5d4:	7018      	strb	r0, [r3, #0]
  31f5d6:	9a6a      	ldr	r2, [sp, #424]
  31f5d8:	9805      	ldr	r0, [sp, #20]
  31f5da:	9905      	ldr	r1, [sp, #20]
  31f5dc:	926c      	str	r2, [sp, #432]
  31f5de:	78c0      	ldrb	r0, [r0, #3]
  31f5e0:	9a05      	ldr	r2, [sp, #20]
  31f5e2:	ab6c      	add	r3, sp, #432
  31f5e4:	905a      	str	r0, [sp, #360]
  31f5e6:	7889      	ldrb	r1, [r1, #2]
  31f5e8:	4648      	mov	r0, r9
  31f5ea:	915b      	str	r1, [sp, #364]
  31f5ec:	7852      	ldrb	r2, [r2, #1]
  31f5ee:	4649      	mov	r1, r9
  31f5f0:	925c      	str	r2, [sp, #368]
  31f5f2:	78c0      	ldrb	r0, [r0, #3]
  31f5f4:	464a      	mov	r2, r9
  31f5f6:	905d      	str	r0, [sp, #372]
  31f5f8:	7889      	ldrb	r1, [r1, #2]
  31f5fa:	4648      	mov	r0, r9
  31f5fc:	915e      	str	r1, [sp, #376]
  31f5fe:	7852      	ldrb	r2, [r2, #1]
  31f600:	4659      	mov	r1, fp
  31f602:	925f      	str	r2, [sp, #380]
  31f604:	7800      	ldrb	r0, [r0, #0]
  31f606:	465a      	mov	r2, fp
  31f608:	9060      	str	r0, [sp, #384]
  31f60a:	78c9      	ldrb	r1, [r1, #3]
  31f60c:	4658      	mov	r0, fp
  31f60e:	9161      	str	r1, [sp, #388]
  31f610:	7892      	ldrb	r2, [r2, #2]
  31f612:	4659      	mov	r1, fp
  31f614:	9262      	str	r2, [sp, #392]
  31f616:	7840      	ldrb	r0, [r0, #1]
  31f618:	9a02      	ldr	r2, [sp, #8]
  31f61a:	9063      	str	r0, [sp, #396]
  31f61c:	78d2      	ldrb	r2, [r2, #3]
  31f61e:	9802      	ldr	r0, [sp, #8]
  31f620:	780e      	ldrb	r6, [r1, #0]
  31f622:	9264      	str	r2, [sp, #400]
  31f624:	7880      	ldrb	r0, [r0, #2]
  31f626:	9065      	str	r0, [sp, #404]
  31f628:	9902      	ldr	r1, [sp, #8]
  31f62a:	9803      	ldr	r0, [sp, #12]
  31f62c:	9a02      	ldr	r2, [sp, #8]
  31f62e:	7849      	ldrb	r1, [r1, #1]
  31f630:	9166      	str	r1, [sp, #408]
  31f632:	78c0      	ldrb	r0, [r0, #3]
  31f634:	9903      	ldr	r1, [sp, #12]
  31f636:	7817      	ldrb	r7, [r2, #0]
  31f638:	9002      	str	r0, [sp, #8]
  31f63a:	7889      	ldrb	r1, [r1, #2]
  31f63c:	9a03      	ldr	r2, [sp, #12]
  31f63e:	9167      	str	r1, [sp, #412]
  31f640:	9904      	ldr	r1, [sp, #16]
  31f642:	7855      	ldrb	r5, [r2, #1]
  31f644:	7810      	ldrb	r0, [r2, #0]
  31f646:	78c9      	ldrb	r1, [r1, #3]
  31f648:	9a04      	ldr	r2, [sp, #16]
  31f64a:	4684      	mov	ip, r0
  31f64c:	9103      	str	r1, [sp, #12]
  31f64e:	7892      	ldrb	r2, [r2, #2]
  31f650:	9904      	ldr	r1, [sp, #16]
  31f652:	9268      	str	r2, [sp, #416]
  31f654:	7848      	ldrb	r0, [r1, #1]
  31f656:	780a      	ldrb	r2, [r1, #0]
  31f658:	78d9      	ldrb	r1, [r3, #3]
  31f65a:	4690      	mov	r8, r2
  31f65c:	9104      	str	r1, [sp, #16]
  31f65e:	789a      	ldrb	r2, [r3, #2]
  31f660:	9269      	str	r2, [sp, #420]
  31f662:	7859      	ldrb	r1, [r3, #1]
  31f664:	9a05      	ldr	r2, [sp, #20]
  31f666:	9101      	str	r1, [sp, #4]
  31f668:	781b      	ldrb	r3, [r3, #0]
  31f66a:	2178      	movs	r1, #120
  31f66c:	9300      	str	r3, [sp, #0]
  31f66e:	7812      	ldrb	r2, [r2, #0]
  31f670:	1c23      	adds	r3, r4, #0
  31f672:	3370      	adds	r3, #112
  31f674:	545a      	strb	r2, [r3, r1]
  31f676:	a95c      	add	r1, sp, #368
  31f678:	7809      	ldrb	r1, [r1, #0]
  31f67a:	2279      	movs	r2, #121
  31f67c:	5499      	strb	r1, [r3, r2]
  31f67e:	a95b      	add	r1, sp, #364
  31f680:	7809      	ldrb	r1, [r1, #0]
  31f682:	227a      	movs	r2, #122
  31f684:	5499      	strb	r1, [r3, r2]
  31f686:	a95a      	add	r1, sp, #360
  31f688:	7809      	ldrb	r1, [r1, #0]
  31f68a:	227b      	movs	r2, #123
  31f68c:	5499      	strb	r1, [r3, r2]
  31f68e:	a960      	add	r1, sp, #384
  31f690:	7809      	ldrb	r1, [r1, #0]
  31f692:	227c      	movs	r2, #124
  31f694:	5499      	strb	r1, [r3, r2]
  31f696:	a95f      	add	r1, sp, #380
  31f698:	7809      	ldrb	r1, [r1, #0]
  31f69a:	227d      	movs	r2, #125
  31f69c:	5499      	strb	r1, [r3, r2]
  31f69e:	a95e      	add	r1, sp, #376
  31f6a0:	7809      	ldrb	r1, [r1, #0]
  31f6a2:	227e      	movs	r2, #126
  31f6a4:	5499      	strb	r1, [r3, r2]
  31f6a6:	a95d      	add	r1, sp, #372
  31f6a8:	7809      	ldrb	r1, [r1, #0]
  31f6aa:	227f      	movs	r2, #127
  31f6ac:	5499      	strb	r1, [r3, r2]
  31f6ae:	2280      	movs	r2, #128
  31f6b0:	549e      	strb	r6, [r3, r2]
  31f6b2:	a963      	add	r1, sp, #396
  31f6b4:	7809      	ldrb	r1, [r1, #0]
  31f6b6:	2681      	movs	r6, #129
  31f6b8:	aa62      	add	r2, sp, #392
  31f6ba:	5599      	strb	r1, [r3, r6]
  31f6bc:	7812      	ldrb	r2, [r2, #0]
  31f6be:	2682      	movs	r6, #130
  31f6c0:	a961      	add	r1, sp, #388
  31f6c2:	559a      	strb	r2, [r3, r6]
  31f6c4:	7809      	ldrb	r1, [r1, #0]
  31f6c6:	2683      	movs	r6, #131
  31f6c8:	aa66      	add	r2, sp, #408
  31f6ca:	5599      	strb	r1, [r3, r6]
  31f6cc:	2684      	movs	r6, #132
  31f6ce:	559f      	strb	r7, [r3, r6]
  31f6d0:	7812      	ldrb	r2, [r2, #0]
  31f6d2:	2685      	movs	r6, #133
  31f6d4:	a965      	add	r1, sp, #404
  31f6d6:	559a      	strb	r2, [r3, r6]
  31f6d8:	7809      	ldrb	r1, [r1, #0]
  31f6da:	2686      	movs	r6, #134
  31f6dc:	aa64      	add	r2, sp, #400
  31f6de:	5599      	strb	r1, [r3, r6]
  31f6e0:	7812      	ldrb	r2, [r2, #0]
  31f6e2:	2687      	movs	r6, #135
  31f6e4:	4661      	mov	r1, ip
  31f6e6:	559a      	strb	r2, [r3, r6]
  31f6e8:	2688      	movs	r6, #136
  31f6ea:	5599      	strb	r1, [r3, r6]
  31f6ec:	2689      	movs	r6, #137
  31f6ee:	559d      	strb	r5, [r3, r6]
  31f6f0:	aa67      	add	r2, sp, #412
  31f6f2:	7812      	ldrb	r2, [r2, #0]
  31f6f4:	258a      	movs	r5, #138
  31f6f6:	4669      	mov	r1, sp
  31f6f8:	555a      	strb	r2, [r3, r5]
  31f6fa:	2208      	movs	r2, #8
  31f6fc:	5c51      	ldrb	r1, [r2, r1]
  31f6fe:	258b      	movs	r5, #139
  31f700:	4642      	mov	r2, r8
  31f702:	5559      	strb	r1, [r3, r5]
  31f704:	258c      	movs	r5, #140
  31f706:	555a      	strb	r2, [r3, r5]
  31f708:	258d      	movs	r5, #141
  31f70a:	5558      	strb	r0, [r3, r5]
  31f70c:	a968      	add	r1, sp, #416
  31f70e:	7809      	ldrb	r1, [r1, #0]
  31f710:	208e      	movs	r0, #142
  31f712:	466a      	mov	r2, sp
  31f714:	5419      	strb	r1, [r3, r0]
  31f716:	210c      	movs	r1, #12
  31f718:	5c8a      	ldrb	r2, [r1, r2]
  31f71a:	208f      	movs	r0, #143
  31f71c:	4669      	mov	r1, sp
  31f71e:	541a      	strb	r2, [r3, r0]
  31f720:	7809      	ldrb	r1, [r1, #0]
  31f722:	466a      	mov	r2, sp
  31f724:	2090      	movs	r0, #144
  31f726:	5419      	strb	r1, [r3, r0]
  31f728:	1d10      	adds	r0, r2, #4
  31f72a:	7802      	ldrb	r2, [r0, #0]
  31f72c:	2191      	movs	r1, #145
  31f72e:	a869      	add	r0, sp, #420
  31f730:	545a      	strb	r2, [r3, r1]
  31f732:	7800      	ldrb	r0, [r0, #0]
  31f734:	2292      	movs	r2, #146
  31f736:	4669      	mov	r1, sp
  31f738:	5498      	strb	r0, [r3, r2]
  31f73a:	2010      	movs	r0, #16
  31f73c:	5c41      	ldrb	r1, [r0, r1]
  31f73e:	2293      	movs	r2, #147
  31f740:	4650      	mov	r0, sl
  31f742:	5499      	strb	r1, [r3, r2]
  31f744:	2294      	movs	r2, #148
  31f746:	5098      	str	r0, [r3, r2]
  31f748:	2298      	movs	r2, #152
  31f74a:	5098      	str	r0, [r3, r2]
  31f74c:	4a18      	ldr	r2, [pc, #96]	(31f7b0 <_ZN7DayTimeC1Ev+0x880>)
  31f74e:	219c      	movs	r1, #156
  31f750:	a841      	add	r0, sp, #260
  31f752:	505a      	str	r2, [r3, r1]
  31f754:	7800      	ldrb	r0, [r0, #0]
  31f756:	2150      	movs	r1, #80
  31f758:	5458      	strb	r0, [r3, r1]
  31f75a:	a840      	add	r0, sp, #256
  31f75c:	7800      	ldrb	r0, [r0, #0]
  31f75e:	2151      	movs	r1, #81
  31f760:	5458      	strb	r0, [r3, r1]
  31f762:	a83f      	add	r0, sp, #252
  31f764:	7800      	ldrb	r0, [r0, #0]
  31f766:	2152      	movs	r1, #82
  31f768:	5458      	strb	r0, [r3, r1]
  31f76a:	a83e      	add	r0, sp, #248
  31f76c:	7800      	ldrb	r0, [r0, #0]
  31f76e:	2153      	movs	r1, #83
  31f770:	5458      	strb	r0, [r3, r1]
  31f772:	a845      	add	r0, sp, #276
  31f774:	7800      	ldrb	r0, [r0, #0]
  31f776:	2154      	movs	r1, #84
  31f778:	5458      	strb	r0, [r3, r1]
  31f77a:	a844      	add	r0, sp, #272
  31f77c:	7800      	ldrb	r0, [r0, #0]
  31f77e:	2155      	movs	r1, #85
  31f780:	5458      	strb	r0, [r3, r1]
  31f782:	e017      	b.n	31f7b4 <_ZN7DayTimeC1Ev+0x884>
  31f784:	ffbc8269 	.word	0xffbc8269
  31f788:	ffffde8a 	.word	0xffffde8a
  31f78c:	96ffffff 	.word	0x96ffffff
  31f790:	ffddc09a 	.word	0xffddc09a
  31f794:	ffe0ba93 	.word	0xffe0ba93
  31f798:	ff00113f 	.word	0xff00113f
  31f79c:	ff00003b 	.word	0xff00003b
  31f7a0:	ff1a2d53 	.word	0xff1a2d53
  31f7a4:	ff3a576f 	.word	0xff3a576f
  31f7a8:	ff3b3b5c 	.word	0xff3b3b5c
  31f7ac:	ff212136 	.word	0xff212136
  31f7b0:	47435000 	.word	0x47435000
  31f7b4:	a843      	add	r0, sp, #268
  31f7b6:	7800      	ldrb	r0, [r0, #0]
  31f7b8:	2156      	movs	r1, #86
  31f7ba:	5458      	strb	r0, [r3, r1]
  31f7bc:	a842      	add	r0, sp, #264
  31f7be:	7800      	ldrb	r0, [r0, #0]
  31f7c0:	2157      	movs	r1, #87
  31f7c2:	5458      	strb	r0, [r3, r1]
  31f7c4:	a849      	add	r0, sp, #292
  31f7c6:	7800      	ldrb	r0, [r0, #0]
  31f7c8:	2158      	movs	r1, #88
  31f7ca:	5458      	strb	r0, [r3, r1]
  31f7cc:	a848      	add	r0, sp, #288
  31f7ce:	7800      	ldrb	r0, [r0, #0]
  31f7d0:	2159      	movs	r1, #89
  31f7d2:	5458      	strb	r0, [r3, r1]
  31f7d4:	a847      	add	r0, sp, #284
  31f7d6:	7800      	ldrb	r0, [r0, #0]
  31f7d8:	215a      	movs	r1, #90
  31f7da:	5458      	strb	r0, [r3, r1]
  31f7dc:	a846      	add	r0, sp, #280
  31f7de:	7800      	ldrb	r0, [r0, #0]
  31f7e0:	215b      	movs	r1, #91
  31f7e2:	5458      	strb	r0, [r3, r1]
  31f7e4:	a84d      	add	r0, sp, #308
  31f7e6:	7800      	ldrb	r0, [r0, #0]
  31f7e8:	215c      	movs	r1, #92
  31f7ea:	5458      	strb	r0, [r3, r1]
  31f7ec:	a84c      	add	r0, sp, #304
  31f7ee:	7800      	ldrb	r0, [r0, #0]
  31f7f0:	215d      	movs	r1, #93
  31f7f2:	5458      	strb	r0, [r3, r1]
  31f7f4:	a84b      	add	r0, sp, #300
  31f7f6:	7800      	ldrb	r0, [r0, #0]
  31f7f8:	215e      	movs	r1, #94
  31f7fa:	5458      	strb	r0, [r3, r1]
  31f7fc:	a84a      	add	r0, sp, #296
  31f7fe:	7800      	ldrb	r0, [r0, #0]
  31f800:	215f      	movs	r1, #95
  31f802:	5458      	strb	r0, [r3, r1]
  31f804:	a851      	add	r0, sp, #324
  31f806:	7800      	ldrb	r0, [r0, #0]
  31f808:	2160      	movs	r1, #96
  31f80a:	5458      	strb	r0, [r3, r1]
  31f80c:	a850      	add	r0, sp, #320
  31f80e:	7800      	ldrb	r0, [r0, #0]
  31f810:	2161      	movs	r1, #97
  31f812:	5458      	strb	r0, [r3, r1]
  31f814:	a84f      	add	r0, sp, #316
  31f816:	7800      	ldrb	r0, [r0, #0]
  31f818:	2162      	movs	r1, #98
  31f81a:	5458      	strb	r0, [r3, r1]
  31f81c:	a84e      	add	r0, sp, #312
  31f81e:	7800      	ldrb	r0, [r0, #0]
  31f820:	2163      	movs	r1, #99
  31f822:	5458      	strb	r0, [r3, r1]
  31f824:	a855      	add	r0, sp, #340
  31f826:	7800      	ldrb	r0, [r0, #0]
  31f828:	2164      	movs	r1, #100
  31f82a:	5458      	strb	r0, [r3, r1]
  31f82c:	a854      	add	r0, sp, #336
  31f82e:	7800      	ldrb	r0, [r0, #0]
  31f830:	2165      	movs	r1, #101
  31f832:	5458      	strb	r0, [r3, r1]
  31f834:	a853      	add	r0, sp, #332
  31f836:	7800      	ldrb	r0, [r0, #0]
  31f838:	2166      	movs	r1, #102
  31f83a:	5458      	strb	r0, [r3, r1]
  31f83c:	a852      	add	r0, sp, #328
  31f83e:	7800      	ldrb	r0, [r0, #0]
  31f840:	2167      	movs	r1, #103
  31f842:	5458      	strb	r0, [r3, r1]
  31f844:	a959      	add	r1, sp, #356
  31f846:	7808      	ldrb	r0, [r1, #0]
  31f848:	2168      	movs	r1, #104
  31f84a:	5458      	strb	r0, [r3, r1]
  31f84c:	a958      	add	r1, sp, #352
  31f84e:	7808      	ldrb	r0, [r1, #0]
  31f850:	2169      	movs	r1, #105
  31f852:	5458      	strb	r0, [r3, r1]
  31f854:	a857      	add	r0, sp, #348
  31f856:	7800      	ldrb	r0, [r0, #0]
  31f858:	216a      	movs	r1, #106
  31f85a:	5458      	strb	r0, [r3, r1]
  31f85c:	a856      	add	r0, sp, #344
  31f85e:	7800      	ldrb	r0, [r0, #0]
  31f860:	216b      	movs	r1, #107
  31f862:	675a      	str	r2, [r3, #116]
  31f864:	5458      	strb	r0, [r3, r1]
  31f866:	4651      	mov	r1, sl
  31f868:	66d9      	str	r1, [r3, #108]
  31f86a:	6719      	str	r1, [r3, #112]
  31f86c:	a825      	add	r0, sp, #148
  31f86e:	7801      	ldrb	r1, [r0, #0]
  31f870:	2028      	movs	r0, #40
  31f872:	5419      	strb	r1, [r3, r0]
  31f874:	a824      	add	r0, sp, #144
  31f876:	7800      	ldrb	r0, [r0, #0]
  31f878:	2129      	movs	r1, #41
  31f87a:	5458      	strb	r0, [r3, r1]
  31f87c:	a823      	add	r0, sp, #140
  31f87e:	7800      	ldrb	r0, [r0, #0]
  31f880:	212a      	movs	r1, #42
  31f882:	5458      	strb	r0, [r3, r1]
  31f884:	a822      	add	r0, sp, #136
  31f886:	7800      	ldrb	r0, [r0, #0]
  31f888:	212b      	movs	r1, #43
  31f88a:	5458      	strb	r0, [r3, r1]
  31f88c:	a829      	add	r0, sp, #164
  31f88e:	7800      	ldrb	r0, [r0, #0]
  31f890:	212c      	movs	r1, #44
  31f892:	5458      	strb	r0, [r3, r1]
  31f894:	a828      	add	r0, sp, #160
  31f896:	7800      	ldrb	r0, [r0, #0]
  31f898:	212d      	movs	r1, #45
  31f89a:	5458      	strb	r0, [r3, r1]
  31f89c:	a827      	add	r0, sp, #156
  31f89e:	7800      	ldrb	r0, [r0, #0]
  31f8a0:	212e      	movs	r1, #46
  31f8a2:	5458      	strb	r0, [r3, r1]
  31f8a4:	a826      	add	r0, sp, #152
  31f8a6:	7800      	ldrb	r0, [r0, #0]
  31f8a8:	212f      	movs	r1, #47
  31f8aa:	5458      	strb	r0, [r3, r1]
  31f8ac:	a92d      	add	r1, sp, #180
  31f8ae:	7808      	ldrb	r0, [r1, #0]
  31f8b0:	2130      	movs	r1, #48
  31f8b2:	5458      	strb	r0, [r3, r1]
  31f8b4:	a82c      	add	r0, sp, #176
  31f8b6:	7800      	ldrb	r0, [r0, #0]
  31f8b8:	2131      	movs	r1, #49
  31f8ba:	5458      	strb	r0, [r3, r1]
  31f8bc:	a82b      	add	r0, sp, #172
  31f8be:	7800      	ldrb	r0, [r0, #0]
  31f8c0:	2132      	movs	r1, #50
  31f8c2:	5458      	strb	r0, [r3, r1]
  31f8c4:	a82a      	add	r0, sp, #168
  31f8c6:	7800      	ldrb	r0, [r0, #0]
  31f8c8:	2133      	movs	r1, #51
  31f8ca:	5458      	strb	r0, [r3, r1]
  31f8cc:	a831      	add	r0, sp, #196
  31f8ce:	7800      	ldrb	r0, [r0, #0]
  31f8d0:	2134      	movs	r1, #52
  31f8d2:	5458      	strb	r0, [r3, r1]
  31f8d4:	a830      	add	r0, sp, #192
  31f8d6:	7800      	ldrb	r0, [r0, #0]
  31f8d8:	2135      	movs	r1, #53
  31f8da:	5458      	strb	r0, [r3, r1]
  31f8dc:	a82f      	add	r0, sp, #188
  31f8de:	7800      	ldrb	r0, [r0, #0]
  31f8e0:	2136      	movs	r1, #54
  31f8e2:	5458      	strb	r0, [r3, r1]
  31f8e4:	a82e      	add	r0, sp, #184
  31f8e6:	7800      	ldrb	r0, [r0, #0]
  31f8e8:	2137      	movs	r1, #55
  31f8ea:	5458      	strb	r0, [r3, r1]
  31f8ec:	a835      	add	r0, sp, #212
  31f8ee:	7800      	ldrb	r0, [r0, #0]
  31f8f0:	2138      	movs	r1, #56
  31f8f2:	5458      	strb	r0, [r3, r1]
  31f8f4:	a834      	add	r0, sp, #208
  31f8f6:	7800      	ldrb	r0, [r0, #0]
  31f8f8:	2139      	movs	r1, #57
  31f8fa:	5458      	strb	r0, [r3, r1]
  31f8fc:	a833      	add	r0, sp, #204
  31f8fe:	7800      	ldrb	r0, [r0, #0]
  31f900:	213a      	movs	r1, #58
  31f902:	5458      	strb	r0, [r3, r1]
  31f904:	a832      	add	r0, sp, #200
  31f906:	7800      	ldrb	r0, [r0, #0]
  31f908:	213b      	movs	r1, #59
  31f90a:	5458      	strb	r0, [r3, r1]
  31f90c:	a839      	add	r0, sp, #228
  31f90e:	7800      	ldrb	r0, [r0, #0]
  31f910:	213c      	movs	r1, #60
  31f912:	5458      	strb	r0, [r3, r1]
  31f914:	a838      	add	r0, sp, #224
  31f916:	7800      	ldrb	r0, [r0, #0]
  31f918:	213d      	movs	r1, #61
  31f91a:	5458      	strb	r0, [r3, r1]
  31f91c:	a837      	add	r0, sp, #220
  31f91e:	7800      	ldrb	r0, [r0, #0]
  31f920:	213e      	movs	r1, #62
  31f922:	5458      	strb	r0, [r3, r1]
  31f924:	a836      	add	r0, sp, #216
  31f926:	7800      	ldrb	r0, [r0, #0]
  31f928:	213f      	movs	r1, #63
  31f92a:	5458      	strb	r0, [r3, r1]
  31f92c:	a83d      	add	r0, sp, #244
  31f92e:	7800      	ldrb	r0, [r0, #0]
  31f930:	2140      	movs	r1, #64
  31f932:	5458      	strb	r0, [r3, r1]
  31f934:	a83c      	add	r0, sp, #240
  31f936:	7800      	ldrb	r0, [r0, #0]
  31f938:	2141      	movs	r1, #65
  31f93a:	5458      	strb	r0, [r3, r1]
  31f93c:	a83b      	add	r0, sp, #236
  31f93e:	7800      	ldrb	r0, [r0, #0]
  31f940:	2142      	movs	r1, #66
  31f942:	5458      	strb	r0, [r3, r1]
  31f944:	a83a      	add	r0, sp, #232
  31f946:	7800      	ldrb	r0, [r0, #0]
  31f948:	2143      	movs	r1, #67
  31f94a:	64da      	str	r2, [r3, #76]
  31f94c:	5458      	strb	r0, [r3, r1]
  31f94e:	4651      	mov	r1, sl
  31f950:	6459      	str	r1, [r3, #68]
  31f952:	6499      	str	r1, [r3, #72]
  31f954:	aa09      	add	r2, sp, #36
  31f956:	7812      	ldrb	r2, [r2, #0]
  31f958:	a808      	add	r0, sp, #32
  31f95a:	4669      	mov	r1, sp
  31f95c:	701a      	strb	r2, [r3, #0]
  31f95e:	7800      	ldrb	r0, [r0, #0]
  31f960:	221c      	movs	r2, #28
  31f962:	7058      	strb	r0, [r3, #1]
  31f964:	5c51      	ldrb	r1, [r2, r1]
  31f966:	2018      	movs	r0, #24
  31f968:	466a      	mov	r2, sp
  31f96a:	7099      	strb	r1, [r3, #2]
  31f96c:	5c82      	ldrb	r2, [r0, r2]
  31f96e:	a80d      	add	r0, sp, #52
  31f970:	a90c      	add	r1, sp, #48
  31f972:	70da      	strb	r2, [r3, #3]
  31f974:	7800      	ldrb	r0, [r0, #0]
  31f976:	aa0b      	add	r2, sp, #44
  31f978:	7118      	strb	r0, [r3, #4]
  31f97a:	7809      	ldrb	r1, [r1, #0]
  31f97c:	a80a      	add	r0, sp, #40
  31f97e:	7159      	strb	r1, [r3, #5]
  31f980:	7812      	ldrb	r2, [r2, #0]
  31f982:	a911      	add	r1, sp, #68
  31f984:	719a      	strb	r2, [r3, #6]
  31f986:	7800      	ldrb	r0, [r0, #0]
  31f988:	aa10      	add	r2, sp, #64
  31f98a:	71d8      	strb	r0, [r3, #7]
  31f98c:	7809      	ldrb	r1, [r1, #0]
  31f98e:	a80f      	add	r0, sp, #60
  31f990:	7219      	strb	r1, [r3, #8]
  31f992:	7812      	ldrb	r2, [r2, #0]
  31f994:	a90e      	add	r1, sp, #56
  31f996:	725a      	strb	r2, [r3, #9]
  31f998:	7800      	ldrb	r0, [r0, #0]
  31f99a:	aa15      	add	r2, sp, #84
  31f99c:	7298      	strb	r0, [r3, #10]
  31f99e:	7809      	ldrb	r1, [r1, #0]
  31f9a0:	a814      	add	r0, sp, #80
  31f9a2:	72d9      	strb	r1, [r3, #11]
  31f9a4:	7812      	ldrb	r2, [r2, #0]
  31f9a6:	a913      	add	r1, sp, #76
  31f9a8:	731a      	strb	r2, [r3, #12]
  31f9aa:	7800      	ldrb	r0, [r0, #0]
  31f9ac:	aa12      	add	r2, sp, #72
  31f9ae:	7358      	strb	r0, [r3, #13]
  31f9b0:	7809      	ldrb	r1, [r1, #0]
  31f9b2:	a819      	add	r0, sp, #100
  31f9b4:	7399      	strb	r1, [r3, #14]
  31f9b6:	7812      	ldrb	r2, [r2, #0]
  31f9b8:	a918      	add	r1, sp, #96
  31f9ba:	73da      	strb	r2, [r3, #15]
  31f9bc:	7800      	ldrb	r0, [r0, #0]
  31f9be:	aa17      	add	r2, sp, #92
  31f9c0:	7418      	strb	r0, [r3, #16]
  31f9c2:	7809      	ldrb	r1, [r1, #0]
  31f9c4:	a816      	add	r0, sp, #88
  31f9c6:	7459      	strb	r1, [r3, #17]
  31f9c8:	7812      	ldrb	r2, [r2, #0]
  31f9ca:	a91d      	add	r1, sp, #116
  31f9cc:	749a      	strb	r2, [r3, #18]
  31f9ce:	7800      	ldrb	r0, [r0, #0]
  31f9d0:	aa1c      	add	r2, sp, #112
  31f9d2:	74d8      	strb	r0, [r3, #19]
  31f9d4:	7809      	ldrb	r1, [r1, #0]
  31f9d6:	a81b      	add	r0, sp, #108
  31f9d8:	7519      	strb	r1, [r3, #20]
  31f9da:	7812      	ldrb	r2, [r2, #0]
  31f9dc:	a91a      	add	r1, sp, #104
  31f9de:	755a      	strb	r2, [r3, #21]
  31f9e0:	7800      	ldrb	r0, [r0, #0]
  31f9e2:	aa21      	add	r2, sp, #132
  31f9e4:	7598      	strb	r0, [r3, #22]
  31f9e6:	7809      	ldrb	r1, [r1, #0]
  31f9e8:	a820      	add	r0, sp, #128
  31f9ea:	75d9      	strb	r1, [r3, #23]
  31f9ec:	7812      	ldrb	r2, [r2, #0]
  31f9ee:	a91f      	add	r1, sp, #124
  31f9f0:	761a      	strb	r2, [r3, #24]
  31f9f2:	7800      	ldrb	r0, [r0, #0]
  31f9f4:	aa1e      	add	r2, sp, #120
  31f9f6:	7658      	strb	r0, [r3, #25]
  31f9f8:	7809      	ldrb	r1, [r1, #0]
  31f9fa:	4650      	mov	r0, sl
  31f9fc:	7699      	strb	r1, [r3, #26]
  31f9fe:	7812      	ldrb	r2, [r2, #0]
  31fa00:	61d8      	str	r0, [r3, #28]
  31fa02:	6218      	str	r0, [r3, #32]
  31fa04:	76da      	strb	r2, [r3, #27]
  31fa06:	4a06      	ldr	r2, [pc, #24]	(31fa20 <_ZN7DayTimeC1Ev+0xaf0>)
  31fa08:	1c20      	adds	r0, r4, #0
  31fa0a:	625a      	str	r2, [r3, #36]
  31fa0c:	2389      	movs	r3, #137
  31fa0e:	009b      	lsls	r3, r3, #2
  31fa10:	449d      	add	sp, r3
  31fa12:	bc3c      	pop	{r2, r3, r4, r5}
  31fa14:	4690      	mov	r8, r2
  31fa16:	4699      	mov	r9, r3
  31fa18:	46a2      	mov	sl, r4
  31fa1a:	46ab      	mov	fp, r5
  31fa1c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31fa1e:	46c0      	nop			(mov r8, r8)
  31fa20:	4708b800 	.word	0x4708b800
