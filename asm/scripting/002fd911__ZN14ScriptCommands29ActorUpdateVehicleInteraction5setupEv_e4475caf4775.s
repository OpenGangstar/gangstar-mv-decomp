/* _ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv
 * ScriptCommands::ActorUpdateVehicleInteraction::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66755
 * Address: 0x002fd911  Size: 0x394
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66755
 * Status: analysis listing
 */

002fd910 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv>:
  2fd910:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fd912:	1c05      	adds	r5, r0, #0
  2fd914:	b085      	sub	sp, #20
  2fd916:	69a9      	ldr	r1, [r5, #24]
  2fd918:	6840      	ldr	r0, [r0, #4]
  2fd91a:	f7ea faad 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fd91e:	6a29      	ldr	r1, [r5, #32]
  2fd920:	1c04      	adds	r4, r0, #0
  2fd922:	6868      	ldr	r0, [r5, #4]
  2fd924:	f7ea faa8 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fd928:	6823      	ldr	r3, [r4, #0]
  2fd92a:	1c07      	adds	r7, r0, #0
  2fd92c:	1c39      	adds	r1, r7, #0
  2fd92e:	6adb      	ldr	r3, [r3, #44]
  2fd930:	1c20      	adds	r0, r4, #0
  2fd932:	4798      	blx	r3
  2fd934:	4bd4      	ldr	r3, [pc, #848]	(2fdc88 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x378>)
  2fd936:	2200      	movs	r2, #0
  2fd938:	1c20      	adds	r0, r4, #0
  2fd93a:	54e2      	strb	r2, [r4, r3]
  2fd93c:	6822      	ldr	r2, [r4, #0]
  2fd93e:	2384      	movs	r3, #132
  2fd940:	005b      	lsls	r3, r3, #1
  2fd942:	58d3      	ldr	r3, [r2, r3]
  2fd944:	1c39      	adds	r1, r7, #0
  2fd946:	4ed1      	ldr	r6, [pc, #836]	(2fdc8c <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x37c>)
  2fd948:	4798      	blx	r3
  2fd94a:	692b      	ldr	r3, [r5, #16]
  2fd94c:	447e      	add	r6, pc
  2fd94e:	2b0b      	cmp	r3, #11
  2fd950:	d82b      	bhi.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fd952:	4acf      	ldr	r2, [pc, #828]	(2fdc90 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x380>)
  2fd954:	009b      	lsls	r3, r3, #2
  2fd956:	18b2      	adds	r2, r6, r2
  2fd958:	58d3      	ldr	r3, [r2, r3]
  2fd95a:	189a      	adds	r2, r3, r2
  2fd95c:	4697      	mov	pc, r2
  2fd95e:	1c20      	adds	r0, r4, #0
  2fd960:	f00e fd86 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2fd964:	2800      	cmp	r0, #0
  2fd966:	d000      	beq.n	2fd96a <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x5a>
  2fd968:	e13f      	b.n	2fdbea <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x2da>
  2fd96a:	23ce      	movs	r3, #206
  2fd96c:	00db      	lsls	r3, r3, #3
  2fd96e:	2200      	movs	r2, #0
  2fd970:	50e2      	str	r2, [r4, r3]
  2fd972:	1c20      	adds	r0, r4, #0
  2fd974:	f00e fd7c 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2fd978:	2800      	cmp	r0, #0
  2fd97a:	d100      	bne.n	2fd97e <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x6e>
  2fd97c:	e110      	b.n	2fdba0 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x290>
  2fd97e:	25a0      	movs	r5, #160
  2fd980:	00ad      	lsls	r5, r5, #2
  2fd982:	5979      	ldr	r1, [r7, r5]
  2fd984:	2900      	cmp	r1, #0
  2fd986:	d005      	beq.n	2fd994 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x84>
  2fd988:	1c38      	adds	r0, r7, #0
  2fd98a:	f050 fb67 	bl	34e05c <_ZN7Vehicle12addPassengerEP9Character>
  2fd98e:	5978      	ldr	r0, [r7, r5]
  2fd990:	f018 fa64 	bl	315e5c <_ZN9Character15initAsPassengerEv>
  2fd994:	6822      	ldr	r2, [r4, #0]
  2fd996:	23aa      	movs	r3, #170
  2fd998:	005b      	lsls	r3, r3, #1
  2fd99a:	58d3      	ldr	r3, [r2, r3]
  2fd99c:	1c20      	adds	r0, r4, #0
  2fd99e:	4798      	blx	r3
  2fd9a0:	683a      	ldr	r2, [r7, #0]
  2fd9a2:	23f0      	movs	r3, #240
  2fd9a4:	1c38      	adds	r0, r7, #0
  2fd9a6:	58d3      	ldr	r3, [r2, r3]
  2fd9a8:	4798      	blx	r3
  2fd9aa:	b005      	add	sp, #20
  2fd9ac:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fd9ae:	25ce      	movs	r5, #206
  2fd9b0:	00ed      	lsls	r5, r5, #3
  2fd9b2:	5961      	ldr	r1, [r4, r5]
  2fd9b4:	1c38      	adds	r0, r7, #0
  2fd9b6:	f048 fccb 	bl	346350 <_ZNK7Vehicle10isLeftDoorEi>
  2fd9ba:	1c01      	adds	r1, r0, #0
  2fd9bc:	1c38      	adds	r0, r7, #0
  2fd9be:	f048 fd23 	bl	346408 <_ZN7Vehicle9closeDoorEb>
  2fd9c2:	5961      	ldr	r1, [r4, r5]
  2fd9c4:	1c38      	adds	r0, r7, #0
  2fd9c6:	f048 fcc3 	bl	346350 <_ZNK7Vehicle10isLeftDoorEi>
  2fd9ca:	2800      	cmp	r0, #0
  2fd9cc:	d100      	bne.n	2fd9d0 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0xc0>
  2fd9ce:	e0fc      	b.n	2fdbca <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x2ba>
  2fd9d0:	2106      	movs	r1, #6
  2fd9d2:	6822      	ldr	r2, [r4, #0]
  2fd9d4:	9100      	str	r1, [sp, #0]
  2fd9d6:	217d      	movs	r1, #125
  2fd9d8:	9101      	str	r1, [sp, #4]
  2fd9da:	23c4      	movs	r3, #196
  2fd9dc:	2100      	movs	r1, #0
  2fd9de:	9102      	str	r1, [sp, #8]
  2fd9e0:	005b      	lsls	r3, r3, #1
  2fd9e2:	58d5      	ldr	r5, [r2, r3]
  2fd9e4:	22fe      	movs	r2, #254
  2fd9e6:	1c20      	adds	r0, r4, #0
  2fd9e8:	2118      	movs	r1, #24
  2fd9ea:	0592      	lsls	r2, r2, #22
  2fd9ec:	2300      	movs	r3, #0
  2fd9ee:	47a8      	blx	r5
  2fd9f0:	e7db      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fd9f2:	6822      	ldr	r2, [r4, #0]
  2fd9f4:	23d8      	movs	r3, #216
  2fd9f6:	1c20      	adds	r0, r4, #0
  2fd9f8:	58d3      	ldr	r3, [r2, r3]
  2fd9fa:	4798      	blx	r3
  2fd9fc:	683b      	ldr	r3, [r7, #0]
  2fd9fe:	2200      	movs	r2, #0
  2fda00:	1c38      	adds	r0, r7, #0
  2fda02:	6b9b      	ldr	r3, [r3, #56]
  2fda04:	2190      	movs	r1, #144
  2fda06:	4798      	blx	r3
  2fda08:	23ce      	movs	r3, #206
  2fda0a:	00db      	lsls	r3, r3, #3
  2fda0c:	2200      	movs	r2, #0
  2fda0e:	50e2      	str	r2, [r4, r3]
  2fda10:	e7cb      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fda12:	1c20      	adds	r0, r4, #0
  2fda14:	f00e fd2c 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2fda18:	2800      	cmp	r0, #0
  2fda1a:	d000      	beq.n	2fda1e <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x10e>
  2fda1c:	e0ec      	b.n	2fdbf8 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x2e8>
  2fda1e:	23ce      	movs	r3, #206
  2fda20:	00db      	lsls	r3, r3, #3
  2fda22:	58e1      	ldr	r1, [r4, r3]
  2fda24:	1c38      	adds	r0, r7, #0
  2fda26:	f048 fc93 	bl	346350 <_ZNK7Vehicle10isLeftDoorEi>
  2fda2a:	1c01      	adds	r1, r0, #0
  2fda2c:	1c20      	adds	r0, r4, #0
  2fda2e:	f019 fe09 	bl	317644 <_ZN9Character15openVehicleDoorEb>
  2fda32:	e7ba      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fda34:	23ce      	movs	r3, #206
  2fda36:	00db      	lsls	r3, r3, #3
  2fda38:	58e1      	ldr	r1, [r4, r3]
  2fda3a:	1c38      	adds	r0, r7, #0
  2fda3c:	f048 fc88 	bl	346350 <_ZNK7Vehicle10isLeftDoorEi>
  2fda40:	1c01      	adds	r1, r0, #0
  2fda42:	1c20      	adds	r0, r4, #0
  2fda44:	f012 ff02 	bl	31084c <_ZN9Character14throwOutDriverEb>
  2fda48:	1c20      	adds	r0, r4, #0
  2fda4a:	f00e fd11 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2fda4e:	2800      	cmp	r0, #0
  2fda50:	d0ab      	beq.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fda52:	24a0      	movs	r4, #160
  2fda54:	00a4      	lsls	r4, r4, #2
  2fda56:	5938      	ldr	r0, [r7, r4]
  2fda58:	f00e fcf4 	bl	30c444 <_ZNK9Character14canFightPlayerEv>
  2fda5c:	2800      	cmp	r0, #0
  2fda5e:	d0a4      	beq.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fda60:	5938      	ldr	r0, [r7, r4]
  2fda62:	2101      	movs	r1, #1
  2fda64:	f00e fcdc 	bl	30c420 <_ZN9Character11setCanFightEb>
  2fda68:	e79f      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fda6a:	1c20      	adds	r0, r4, #0
  2fda6c:	f00e fd00 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2fda70:	2800      	cmp	r0, #0
  2fda72:	d000      	beq.n	2fda76 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x166>
  2fda74:	e0e0      	b.n	2fdc38 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x328>
  2fda76:	1c20      	adds	r0, r4, #0
  2fda78:	f00e fcea 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2fda7c:	2800      	cmp	r0, #0
  2fda7e:	d000      	beq.n	2fda82 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x172>
  2fda80:	e09c      	b.n	2fdbbc <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x2ac>
  2fda82:	1c20      	adds	r0, r4, #0
  2fda84:	2101      	movs	r1, #1
  2fda86:	f019 fd29 	bl	3174dc <_ZN9Character12changeWeaponEi>
  2fda8a:	23ce      	movs	r3, #206
  2fda8c:	00db      	lsls	r3, r3, #3
  2fda8e:	58e1      	ldr	r1, [r4, r3]
  2fda90:	1c38      	adds	r0, r7, #0
  2fda92:	f048 fc5d 	bl	346350 <_ZNK7Vehicle10isLeftDoorEi>
  2fda96:	2201      	movs	r2, #1
  2fda98:	1c01      	adds	r1, r0, #0
  2fda9a:	2300      	movs	r3, #0
  2fda9c:	1c20      	adds	r0, r4, #0
  2fda9e:	f019 fe2d 	bl	3176fc <_ZN9Character12enterVehicleEbbb>
  2fdaa2:	e782      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fdaa4:	23ce      	movs	r3, #206
  2fdaa6:	00db      	lsls	r3, r3, #3
  2fdaa8:	58e1      	ldr	r1, [r4, r3]
  2fdaaa:	1c38      	adds	r0, r7, #0
  2fdaac:	f048 fc50 	bl	346350 <_ZNK7Vehicle10isLeftDoorEi>
  2fdab0:	1c01      	adds	r1, r0, #0
  2fdab2:	1c20      	adds	r0, r4, #0
  2fdab4:	f018 f982 	bl	315dbc <_ZN9Character26closeVehicleDoorFromInsideEb>
  2fdab8:	e777      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fdaba:	1c38      	adds	r0, r7, #0
  2fdabc:	f048 ffce 	bl	346a5c <_ZNK7Vehicle14getOpenedDoorsEv>
  2fdac0:	1e01      	subs	r1, r0, #0
  2fdac2:	d000      	beq.n	2fdac6 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x1b6>
  2fdac4:	e0d8      	b.n	2fdc78 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x368>
  2fdac6:	1c20      	adds	r0, r4, #0
  2fdac8:	f00e fcd2 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2fdacc:	2800      	cmp	r0, #0
  2fdace:	d100      	bne.n	2fdad2 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x1c2>
  2fdad0:	e76b      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fdad2:	683b      	ldr	r3, [r7, #0]
  2fdad4:	1c38      	adds	r0, r7, #0
  2fdad6:	2190      	movs	r1, #144
  2fdad8:	6b9b      	ldr	r3, [r3, #56]
  2fdada:	2201      	movs	r2, #1
  2fdadc:	4798      	blx	r3
  2fdade:	e764      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fdae0:	23ce      	movs	r3, #206
  2fdae2:	00db      	lsls	r3, r3, #3
  2fdae4:	58e1      	ldr	r1, [r4, r3]
  2fdae6:	1c38      	adds	r0, r7, #0
  2fdae8:	f048 fc32 	bl	346350 <_ZNK7Vehicle10isLeftDoorEi>
  2fdaec:	1c01      	adds	r1, r0, #0
  2fdaee:	1c20      	adds	r0, r4, #0
  2fdaf0:	f018 f87a 	bl	315be8 <_ZN9Character18thrownOutOfVehicleEb>
  2fdaf4:	4b67      	ldr	r3, [pc, #412]	(2fdc94 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x384>)
  2fdaf6:	58e3      	ldr	r3, [r4, r3]
  2fdaf8:	019a      	lsls	r2, r3, #6
  2fdafa:	d400      	bmi.n	2fdafe <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x1ee>
  2fdafc:	e755      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fdafe:	6822      	ldr	r2, [r4, #0]
  2fdb00:	2386      	movs	r3, #134
  2fdb02:	005b      	lsls	r3, r3, #1
  2fdb04:	58d3      	ldr	r3, [r2, r3]
  2fdb06:	1c20      	adds	r0, r4, #0
  2fdb08:	4798      	blx	r3
  2fdb0a:	2800      	cmp	r0, #0
  2fdb0c:	d100      	bne.n	2fdb10 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x200>
  2fdb0e:	e74c      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fdb10:	1c38      	adds	r0, r7, #0
  2fdb12:	1c21      	adds	r1, r4, #0
  2fdb14:	f047 fffe 	bl	345b14 <_ZN7Vehicle15removePassengerEP9Character>
  2fdb18:	e747      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fdb1a:	1c20      	adds	r0, r4, #0
  2fdb1c:	f00e fc98 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2fdb20:	2800      	cmp	r0, #0
  2fdb22:	d136      	bne.n	2fdb92 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x282>
  2fdb24:	1c20      	adds	r0, r4, #0
  2fdb26:	2101      	movs	r1, #1
  2fdb28:	f019 fcd8 	bl	3174dc <_ZN9Character12changeWeaponEi>
  2fdb2c:	23ce      	movs	r3, #206
  2fdb2e:	00db      	lsls	r3, r3, #3
  2fdb30:	58e1      	ldr	r1, [r4, r3]
  2fdb32:	1c38      	adds	r0, r7, #0
  2fdb34:	f048 fc0c 	bl	346350 <_ZNK7Vehicle10isLeftDoorEi>
  2fdb38:	1c01      	adds	r1, r0, #0
  2fdb3a:	1c38      	adds	r0, r7, #0
  2fdb3c:	f04e fcb6 	bl	34c4ac <_ZN7Vehicle8openDoorEb>
  2fdb40:	e733      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fdb42:	1c20      	adds	r0, r4, #0
  2fdb44:	f00e fc94 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2fdb48:	2800      	cmp	r0, #0
  2fdb4a:	d16e      	bne.n	2fdc2a <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x31a>
  2fdb4c:	23ce      	movs	r3, #206
  2fdb4e:	00db      	lsls	r3, r3, #3
  2fdb50:	58e1      	ldr	r1, [r4, r3]
  2fdb52:	1c38      	adds	r0, r7, #0
  2fdb54:	f048 fbfc 	bl	346350 <_ZNK7Vehicle10isLeftDoorEi>
  2fdb58:	1c01      	adds	r1, r0, #0
  2fdb5a:	1c20      	adds	r0, r4, #0
  2fdb5c:	f017 fc7c 	bl	315458 <_ZN9Character16ejectFromVehicleEb>
  2fdb60:	4b4c      	ldr	r3, [pc, #304]	(2fdc94 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x384>)
  2fdb62:	58e3      	ldr	r3, [r4, r3]
  2fdb64:	019a      	lsls	r2, r3, #6
  2fdb66:	d400      	bmi.n	2fdb6a <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x25a>
  2fdb68:	e71f      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fdb6a:	e7c8      	b.n	2fdafe <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x1ee>
  2fdb6c:	23ce      	movs	r3, #206
  2fdb6e:	00db      	lsls	r3, r3, #3
  2fdb70:	58e1      	ldr	r1, [r4, r3]
  2fdb72:	1c38      	adds	r0, r7, #0
  2fdb74:	f048 fbec 	bl	346350 <_ZNK7Vehicle10isLeftDoorEi>
  2fdb78:	2201      	movs	r2, #1
  2fdb7a:	1c01      	adds	r1, r0, #0
  2fdb7c:	1c20      	adds	r0, r4, #0
  2fdb7e:	f017 ff37 	bl	3159f0 <_ZN9Character15getOutOfVehicleEbb>
  2fdb82:	6822      	ldr	r2, [r4, #0]
  2fdb84:	23ae      	movs	r3, #174
  2fdb86:	005b      	lsls	r3, r3, #1
  2fdb88:	58d3      	ldr	r3, [r2, r3]
  2fdb8a:	1c20      	adds	r0, r4, #0
  2fdb8c:	2100      	movs	r1, #0
  2fdb8e:	4798      	blx	r3
  2fdb90:	e70b      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fdb92:	6822      	ldr	r2, [r4, #0]
  2fdb94:	23f8      	movs	r3, #248
  2fdb96:	1c20      	adds	r0, r4, #0
  2fdb98:	58d3      	ldr	r3, [r2, r3]
  2fdb9a:	2101      	movs	r1, #1
  2fdb9c:	4798      	blx	r3
  2fdb9e:	e7c5      	b.n	2fdb2c <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x21c>
  2fdba0:	23a0      	movs	r3, #160
  2fdba2:	009b      	lsls	r3, r3, #2
  2fdba4:	58fb      	ldr	r3, [r7, r3]
  2fdba6:	2b00      	cmp	r3, #0
  2fdba8:	d100      	bne.n	2fdbac <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x29c>
  2fdbaa:	e6f3      	b.n	2fd994 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x84>
  2fdbac:	1c20      	adds	r0, r4, #0
  2fdbae:	f018 f955 	bl	315e5c <_ZN9Character15initAsPassengerEv>
  2fdbb2:	1c38      	adds	r0, r7, #0
  2fdbb4:	1c21      	adds	r1, r4, #0
  2fdbb6:	f050 fa51 	bl	34e05c <_ZN7Vehicle12addPassengerEP9Character>
  2fdbba:	e6f6      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fdbbc:	6822      	ldr	r2, [r4, #0]
  2fdbbe:	23f8      	movs	r3, #248
  2fdbc0:	1c20      	adds	r0, r4, #0
  2fdbc2:	58d3      	ldr	r3, [r2, r3]
  2fdbc4:	2101      	movs	r1, #1
  2fdbc6:	4798      	blx	r3
  2fdbc8:	e75f      	b.n	2fda8a <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x17a>
  2fdbca:	6822      	ldr	r2, [r4, #0]
  2fdbcc:	2106      	movs	r1, #6
  2fdbce:	9100      	str	r1, [sp, #0]
  2fdbd0:	23c4      	movs	r3, #196
  2fdbd2:	217d      	movs	r1, #125
  2fdbd4:	9101      	str	r1, [sp, #4]
  2fdbd6:	9002      	str	r0, [sp, #8]
  2fdbd8:	005b      	lsls	r3, r3, #1
  2fdbda:	58d5      	ldr	r5, [r2, r3]
  2fdbdc:	22fe      	movs	r2, #254
  2fdbde:	1c20      	adds	r0, r4, #0
  2fdbe0:	2119      	movs	r1, #25
  2fdbe2:	0592      	lsls	r2, r2, #22
  2fdbe4:	2300      	movs	r3, #0
  2fdbe6:	47a8      	blx	r5
  2fdbe8:	e6df      	b.n	2fd9aa <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x9a>
  2fdbea:	f784 fc0d 	bl	282408 <_ZN11Application11GetInstanceEv>
  2fdbee:	4b2a      	ldr	r3, [pc, #168]	(2fdc98 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x388>)
  2fdbf0:	58c0      	ldr	r0, [r0, r3]
  2fdbf2:	f7c3 fa99 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  2fdbf6:	e6b8      	b.n	2fd96a <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x5a>
  2fdbf8:	6823      	ldr	r3, [r4, #0]
  2fdbfa:	259e      	movs	r5, #158
  2fdbfc:	006d      	lsls	r5, r5, #1
  2fdbfe:	595b      	ldr	r3, [r3, r5]
  2fdc00:	1c20      	adds	r0, r4, #0
  2fdc02:	4798      	blx	r3
  2fdc04:	2800      	cmp	r0, #0
  2fdc06:	d100      	bne.n	2fdc0a <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x2fa>
  2fdc08:	e709      	b.n	2fda1e <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x10e>
  2fdc0a:	2101      	movs	r1, #1
  2fdc0c:	1c20      	adds	r0, r4, #0
  2fdc0e:	f019 fbc1 	bl	317394 <_ZN9Character11lowerWeaponEb>
  2fdc12:	4b22      	ldr	r3, [pc, #136]	(2fdc9c <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x38c>)
  2fdc14:	1c20      	adds	r0, r4, #0
  2fdc16:	58f3      	ldr	r3, [r6, r3]
  2fdc18:	681e      	ldr	r6, [r3, #0]
  2fdc1a:	6823      	ldr	r3, [r4, #0]
  2fdc1c:	595b      	ldr	r3, [r3, r5]
  2fdc1e:	4798      	blx	r3
  2fdc20:	f7c7 fc80 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2fdc24:	4b1e      	ldr	r3, [pc, #120]	(2fdca0 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x390>)
  2fdc26:	50f0      	str	r0, [r6, r3]
  2fdc28:	e6f9      	b.n	2fda1e <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x10e>
  2fdc2a:	f784 fbed 	bl	282408 <_ZN11Application11GetInstanceEv>
  2fdc2e:	4b1a      	ldr	r3, [pc, #104]	(2fdc98 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x388>)
  2fdc30:	58c0      	ldr	r0, [r0, r3]
  2fdc32:	f7c3 fa75 	bl	2c1120 <_ZN15CControlManager4lockEv>
  2fdc36:	e789      	b.n	2fdb4c <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x23c>
  2fdc38:	6823      	ldr	r3, [r4, #0]
  2fdc3a:	259e      	movs	r5, #158
  2fdc3c:	006d      	lsls	r5, r5, #1
  2fdc3e:	595b      	ldr	r3, [r3, r5]
  2fdc40:	1c20      	adds	r0, r4, #0
  2fdc42:	4798      	blx	r3
  2fdc44:	f7c7 fc6e 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2fdc48:	2801      	cmp	r0, #1
  2fdc4a:	d00e      	beq.n	2fdc6a <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x35a>
  2fdc4c:	2101      	movs	r1, #1
  2fdc4e:	1c20      	adds	r0, r4, #0
  2fdc50:	f019 fba0 	bl	317394 <_ZN9Character11lowerWeaponEb>
  2fdc54:	4b11      	ldr	r3, [pc, #68]	(2fdc9c <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x38c>)
  2fdc56:	1c20      	adds	r0, r4, #0
  2fdc58:	58f3      	ldr	r3, [r6, r3]
  2fdc5a:	681e      	ldr	r6, [r3, #0]
  2fdc5c:	6823      	ldr	r3, [r4, #0]
  2fdc5e:	595b      	ldr	r3, [r3, r5]
  2fdc60:	4798      	blx	r3
  2fdc62:	f7c7 fc5f 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2fdc66:	4b0e      	ldr	r3, [pc, #56]	(2fdca0 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x390>)
  2fdc68:	50f0      	str	r0, [r6, r3]
  2fdc6a:	f784 fbcd 	bl	282408 <_ZN11Application11GetInstanceEv>
  2fdc6e:	4b0a      	ldr	r3, [pc, #40]	(2fdc98 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x388>)
  2fdc70:	58c0      	ldr	r0, [r0, r3]
  2fdc72:	f7c3 fa55 	bl	2c1120 <_ZN15CControlManager4lockEv>
  2fdc76:	e6fe      	b.n	2fda76 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x166>
  2fdc78:	1c38      	adds	r0, r7, #0
  2fdc7a:	f048 fb69 	bl	346350 <_ZNK7Vehicle10isLeftDoorEi>
  2fdc7e:	1c01      	adds	r1, r0, #0
  2fdc80:	1c20      	adds	r0, r4, #0
  2fdc82:	f018 f89b 	bl	315dbc <_ZN9Character26closeVehicleDoorFromInsideEb>
  2fdc86:	e71e      	b.n	2fdac6 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction5setupEv+0x1b6>
  2fdc88:	00000666 	.word	0x00000666
  2fdc8c:	00376238 	.word	0x00376238
  2fdc90:	fff48af8 	.word	0xfff48af8
  2fdc94:	00000584 	.word	0x00000584
  2fdc98:	000179e4 	.word	0x000179e4
  2fdc9c:	00002844 	.word	0x00002844
  2fdca0:	00000724 	.word	0x00000724
