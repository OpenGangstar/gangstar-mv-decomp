/* _ZN7Structs7EnvZone4ReadER10DataStream
 * Structs::EnvZone::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60513
 * Address: 0x0029df21  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60513
 * Status: analysis listing
 */

0029df20 <_ZN7Structs7EnvZone4ReadER10DataStream>:
  29df20:	b570      	push	{r4, r5, r6, lr}
  29df22:	1c05      	adds	r5, r0, #0
  29df24:	1c0c      	adds	r4, r1, #0
  29df26:	f7ff fe15 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29df2a:	1c28      	adds	r0, r5, #0
  29df2c:	1c21      	adds	r1, r4, #0
  29df2e:	3040      	adds	r0, #64
  29df30:	f7ff fdfc 	bl	29db2c <_ZN7Structs6SColor4ReadER10DataStream>
  29df34:	1c20      	adds	r0, r4, #0
  29df36:	f0cb fccd 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  29df3a:	6528      	str	r0, [r5, #80]
  29df3c:	1c28      	adds	r0, r5, #0
  29df3e:	1c21      	adds	r1, r4, #0
  29df40:	3054      	adds	r0, #84
  29df42:	f7ff fdf3 	bl	29db2c <_ZN7Structs6SColor4ReadER10DataStream>
  29df46:	1c28      	adds	r0, r5, #0
  29df48:	1c21      	adds	r1, r4, #0
  29df4a:	3064      	adds	r0, #100
  29df4c:	f7ff fdde 	bl	29db0c <_ZN7Structs8SVector34ReadER10DataStream>
  29df50:	1c28      	adds	r0, r5, #0
  29df52:	1c21      	adds	r1, r4, #0
  29df54:	3070      	adds	r0, #112
  29df56:	f7ff fdd9 	bl	29db0c <_ZN7Structs8SVector34ReadER10DataStream>
  29df5a:	1c20      	adds	r0, r4, #0
  29df5c:	f0cb fcba 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  29df60:	67e8      	str	r0, [r5, #124]
  29df62:	1c20      	adds	r0, r4, #0
  29df64:	f0cb fcb6 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  29df68:	2380      	movs	r3, #128
  29df6a:	50e8      	str	r0, [r5, r3]
  29df6c:	1c28      	adds	r0, r5, #0
  29df6e:	3084      	adds	r0, #132
  29df70:	1c21      	adds	r1, r4, #0
  29df72:	f7ff fddb 	bl	29db2c <_ZN7Structs6SColor4ReadER10DataStream>
  29df76:	bd70      	pop	{r4, r5, r6, pc}
