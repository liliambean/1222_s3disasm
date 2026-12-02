; ===========================================================================
; Music Banks
; ===========================================================================
	cnop -Size_of_Snd_Bank1, $8000	; aligned to end of bank

; ---------------------------------------------------------------------------
; Music Bank 1
; ---------------------------------------------------------------------------
Snd_Bank1_Start:
Snd_Minib:	include "Sound/Music/Miniboss (Sonic 3).asm"
Snd_FinalBoss:	include "Sound/Music/Final Boss.asm"
Snd_Bank1_End

	if Snd_Bank1_End - Snd_Bank1_Start > $8000
		fatal "Snd_Bank1_Start must fit within $8000 bytes, but was $\{Snd_Bank1_End-Snd_Bank1_Start }. Try moving something to the other bank."
	endif
	if Snd_Bank1_End - Snd_Bank1_Start > Size_of_Snd_Bank1
		fatal "Size_of_Snd_Bank1 = $\{Size_of_Snd_Bank1}, but you have $\{Snd_Bank1_End-Snd_Bank1_Start} bytes of music."
	endif

; ---------------------------------------------------------------------------
; Music Bank 2
; ---------------------------------------------------------------------------
Snd_Bank2_Start:	startBank
Snd_AIZ1:	include "Sound/Music/AIZ1.asm"
Snd_AIZ2:	include "Sound/Music/AIZ2.asm"
Snd_HCZ1:	include "Sound/Music/HCZ1.asm"
Snd_HCZ2:	include "Sound/Music/HCZ2.asm"
Snd_MGZ1:	include "Sound/Music/MGZ1.asm"
Snd_MGZ2:	include "Sound/Music/MGZ2.asm"
Snd_CNZ2:	include "Sound/Music/CNZ2.asm"
Snd_CNZ1:	include "Sound/Music/CNZ1.asm"
Snd_FBZ1:	include "Sound/Music/FBZ1 (Sonic 3).asm"
Snd_FBZ2:	include "Sound/Music/FBZ2.asm"
Snd_DDZ:	include "Sound/Music/DDZ.asm"

	finishBank

; ---------------------------------------------------------------------------
; Music Bank 3
; ---------------------------------------------------------------------------
Snd_Bank3_Start:	startBank
Snd_ICZ2:	include "Sound/Music/ICZ2.asm"
Snd_ICZ1:	include "Sound/Music/ICZ1.asm"
Snd_LBZ2:	include "Sound/Music/LBZ2.asm"
Snd_LBZ1:	include "Sound/Music/LBZ1.asm"
Snd_MHZ1:	include "Sound/Music/MHZ1.asm"
Snd_MHZ2:	include "Sound/Music/MHZ2.asm"
Snd_SOZ1:	include "Sound/Music/SOZ1.asm"
Snd_SOZ2:	include "Sound/Music/SOZ2.asm"
Snd_LRZ1:	include "Sound/Music/LRZ1.asm"
Snd_LRZ2:	include "Sound/Music/LRZ2.asm"
Snd_SSZ:	include "Sound/Music/SSZ (Sonic 3).asm"
Snd_DEZ1:	include "Sound/Music/DEZ1.asm"
Snd_DEZ2:	include "Sound/Music/DEZ2.asm"
Snd_Minib_SK:	include "Sound/Music/Miniboss (Sonic & Knuckles).asm"
Snd_Boss:	include "Sound/Music/Zone Boss.asm"
Snd_PachBonus:	include "Sound/Music/Pachinko.asm"
Snd_SpecialS:	include "Sound/Music/Special Stage.asm"
Snd_Results:	include "Sound/Music/Level Outro.asm"
Snd_Menu:	include "Sound/Music/Menu (Sonic 3).asm"

	finishBank

; ---------------------------------------------------------------------------
; Music Bank 4
; ---------------------------------------------------------------------------
Snd_Bank4_Start:	startBank
Snd_SlotBonus:	include "Sound/Music/Slots.asm"
Snd_GumBonus:	include "Sound/Music/Gum Ball Machine.asm"
Snd_Knux:	include "Sound/Music/Knuckles (Sonic 3).asm"
Snd_ALZ:	include "Sound/Music/Azure Lake.asm"
Snd_BPZ:	include "Sound/Music/Balloon Park.asm"
Snd_DPZ:	include "Sound/Music/Desert Palace.asm"
Snd_CGZ:	include "Sound/Music/Chrome Gadget.asm"
Snd_EMZ:	include "Sound/Music/Endless Mine.asm"
Snd_Title:	include "Sound/Music/Title (Sonic 3).asm"
Snd_S3Credits:	include "Sound/Music/Credits (Sonic 3).asm"
Snd_GameOver:	include "Sound/Music/Game Over.asm"
Snd_Continue:	include "Sound/Music/Continue (Sonic 3).asm"
Snd_1UP:	include "Sound/Music/1UP (Sonic 3).asm"
Snd_Emerald:	include "Sound/Music/Chaos Emerald.asm"
Snd_Invic:	include "Sound/Music/Invincible (Sonic 3).asm"
Snd_2PMenu:	include "Sound/Music/Competition Menu.asm"
Snd_Drown:	include "Sound/Music/Countdown.asm"
Snd_PresSega:	include "Sound/Music/Game Complete (Sonic 3).asm"

	finishBank

; ---------------------------------------------------------------------------
; ===========================================================================
; DAC Banks
; ===========================================================================
; DAC Bank 1
; ---------------------------------------------------------------------------
DacBank1:	startDACBank

DAC_86_Data:			include "Sound/DAC/generated/86.inc"
DAC_81_Data:			include "Sound/DAC/generated/81.inc"
DAC_82_83_84_85_Data:		include "Sound/DAC/generated/82-85.inc"
DAC_94_95_96_97_Data:		include "Sound/DAC/generated/94-97.inc"
DAC_90_91_92_93_Data:		include "Sound/DAC/generated/90-93.inc"
DAC_88_Data:			include "Sound/DAC/generated/88.inc"
DAC_8A_8B_Data:			include "Sound/DAC/generated/8A-8B.inc"
DAC_8C_Data:			include "Sound/DAC/generated/8C.inc"
DAC_8D_8E_Data:			include "Sound/DAC/generated/8D-8E.inc"
DAC_87_Data:			include "Sound/DAC/generated/87.inc"
DAC_8F_Data:			include "Sound/DAC/generated/8F.inc"
DAC_89_Data:			include "Sound/DAC/generated/89.inc"
DAC_98_99_9A_Data:		include "Sound/DAC/generated/98-9A.inc"

	finishBank

		align $1000

		include "Sound/Z80 Sound Driver.asm"

; ---------------------------------------------------------------------------
; Dac Bank 2
; ---------------------------------------------------------------------------
DacBank2:	startDACBank

DAC_9B_Data:			include "Sound/DAC/generated/9B.inc"
DAC_9C_Data:			include "Sound/DAC/generated/9C.inc"
DAC_9D_Data:			include "Sound/DAC/generated/9D.inc"
DAC_9E_Data:			include "Sound/DAC/generated/9E.inc"
DAC_9F_Data:			include "Sound/DAC/generated/9F.inc"
DAC_A0_Data:			include "Sound/DAC/generated/A0.inc"
DAC_A1_Data:			include "Sound/DAC/generated/A1.inc"
DAC_A2_Data:			include "Sound/DAC/generated/A2.inc"
DAC_A3_Data:			include "Sound/DAC/generated/A3.inc"
DAC_A4_Data:			include "Sound/DAC/generated/A4.inc"
DAC_A5_Data:			include "Sound/DAC/generated/A5.inc"
DAC_A6_Data:			include "Sound/DAC/generated/A6.inc"
DAC_A7_Data:			include "Sound/DAC/generated/A7.inc"
DAC_A8_Data:			include "Sound/DAC/generated/A8.inc"
DAC_A9_Data:			include "Sound/DAC/generated/A9.inc"
DAC_AA_Data:			include "Sound/DAC/generated/AA.inc"

	finishBank

; ---------------------------------------------------------------------------
; Dac Bank 3
; ---------------------------------------------------------------------------
DacBank3:	startDACBank

DAC_AB_Data:			include "Sound/DAC/generated/AB.inc"
DAC_AC_Data:			include "Sound/DAC/generated/AC.inc"
DAC_AD_AE_Data:			include "Sound/DAC/generated/AD-AE.inc"
DAC_AF_B0_Data:			include "Sound/DAC/generated/AF-B0.inc"
DAC_Unused_Data:		include "Sound/DAC/generated/Unused.inc"
DAC_B1_Data:			include "Sound/DAC/generated/B1.inc"
DAC_B2_B3_Data:			include "Sound/DAC/generated/B2-B3 (Sonic 3).inc"
DAC_B4_C1_C2_C3_C4_Data:	include "Sound/DAC/generated/B4C1-C4.inc"
DAC_B5_Data:			include "Sound/DAC/generated/B5.inc"
DAC_B6_Data:			include "Sound/DAC/generated/B6.inc"
DAC_B7_Data:			include "Sound/DAC/generated/B7.inc"
DAC_B8_B9_Data:			include "Sound/DAC/generated/B8-B9.inc"
DAC_BA_Data:			include "Sound/DAC/generated/BA.inc"
DAC_BB_Data:			include "Sound/DAC/generated/BB.inc"
DAC_BC_Data:			include "Sound/DAC/generated/BC.inc"
DAC_BD_Data:			include "Sound/DAC/generated/BD.inc"
DAC_BE_Data:			include "Sound/DAC/generated/BE.inc"
DAC_BF_Data:			include "Sound/DAC/generated/BF.inc"
DAC_C0_Data:			include "Sound/DAC/generated/C0.inc"

	finishBank

; ===========================================================================
; Sound Bank
; ===========================================================================
SndBank:			startBank

SEGA_PCM:	include "Sound/PCM/generated/Sega.inc"

		align 2
Sound_33:	include "Sound/SFX/33 - Ring (Right).asm"
Sound_34:	include "Sound/SFX/34 - Ring (Left).asm"
Sound_35:	include "Sound/SFX/35 - Death.asm"
Sound_36:	include "Sound/SFX/36 - Skid.asm"
Sound_37:	include "Sound/SFX/37 - Spike Hit.asm"
Sound_38:	include "Sound/SFX/38 - Bubble.asm"
Sound_39:	include "Sound/SFX/39 - Splash.asm"
Sound_3A:	include "Sound/SFX/3A - Shield.asm"
Sound_3B:	include "Sound/SFX/3B - Drown.asm"
Sound_3C:	include "Sound/SFX/3C - Roll.asm"
Sound_3D:	include "Sound/SFX/3D - Break.asm"
Sound_3E:	include "Sound/SFX/3E - Fire Shield.asm"
Sound_3F:	include "Sound/SFX/3F - Bubble Shield.asm"
Sound_40:	include "Sound/SFX/40 - Unknown Shield.asm"
Sound_41:	include "Sound/SFX/41 - Lightning Shield.asm"
Sound_42:	include "Sound/SFX/42 - Insta Shield Attack.asm"
Sound_43:	include "Sound/SFX/43 - Fire Shield Attack.asm"
Sound_44:	include "Sound/SFX/44 - Bubble Shield Attack.asm"
Sound_45:	include "Sound/SFX/45 - Lightning Shield Attack.asm"
Sound_46:	include "Sound/SFX/46 - Whistle.asm"
Sound_47:	include "Sound/SFX/47 - Sand Wall Rise.asm"
Sound_48:	include "Sound/SFX/48 - Blast.asm"
Sound_49:	include "Sound/SFX/49 - Thump.asm"
Sound_4A:	include "Sound/SFX/4A - Grab.asm"
Sound_4B:	include "Sound/SFX/4B - Waterfall Splash.asm"
Sound_4C:	include "Sound/SFX/4C - Glide Land.asm"
Sound_4D:	include "Sound/SFX/4D - Projectile.asm"
Sound_4E:	include "Sound/SFX/4E - Missile Explode.asm"
Sound_4F:	include "Sound/SFX/4F - Flamethrower (Quiet).asm"
Sound_50:	include "Sound/SFX/50 - Boss Activate.asm"
Sound_51:	include "Sound/SFX/51 - Missile Throw.asm"
Sound_52:	include "Sound/SFX/52 - Spike Move.asm"
Sound_53:	include "Sound/SFX/53 - Charging.asm"
Sound_54:	include "Sound/SFX/54 - Boss Laser.asm"
Sound_55:	include "Sound/SFX/55 - Block Conveyor.asm"
Sound_56:	include "Sound/SFX/56 - Flip Bridge.asm"
Sound_57:	include "Sound/SFX/57 - Geyser.asm"
Sound_58:	include "Sound/SFX/58 - Fan Latch.asm"
Sound_59:	include "Sound/SFX/59 - Collapse.asm"
Sound_5A:	include "Sound/SFX/5A - Unknown Charge.asm"
Sound_5B:	include "Sound/SFX/5B - Switch.asm"
Sound_5C:	include "Sound/SFX/5C - Mecha Spark.asm"
Sound_5D:	include "Sound/SFX/5D - Floor Thump.asm"
Sound_5E:	include "Sound/SFX/5E - Laser.asm"
Sound_5F:	include "Sound/SFX/5F - Crash.asm"
Sound_60:	include "Sound/SFX/60 - Boss Zoom.asm"
Sound_61:	include "Sound/SFX/61 - Boss Hit Floor.asm"
Sound_62:	include "Sound/SFX/62 - Jump.asm"
Sound_63:	include "Sound/SFX/63 - Star Post.asm"
Sound_64:	include "Sound/SFX/64 - Pulley Grab.asm"
Sound_65:	include "Sound/SFX/65 - Blue Sphere.asm"
Sound_66:	include "Sound/SFX/66 - All Spheres Collected.asm"
Sound_67:	include "Sound/SFX/67 - Level Projectile.asm"
Sound_68:	include "Sound/SFX/68 - Perfect.asm"
Sound_69:	include "Sound/SFX/69 - Push Block.asm"
Sound_6A:	include "Sound/SFX/6A - Goal.asm"
Sound_6B:	include "Sound/SFX/6B - Action Block.asm"
Sound_6C:	include "Sound/SFX/6C - Splash 2.asm"
Sound_6D:	include "Sound/SFX/6D - Unknown Shift.asm"
Sound_6E:	include "Sound/SFX/6E - Boss Hit.asm"
Sound_6F:	include "Sound/SFX/6F - Rumble 2.asm"
Sound_70:	include "Sound/SFX/70 - Lava Ball.asm"
Sound_71:	include "Sound/SFX/71 - Shield 2.asm"
Sound_72:	include "Sound/SFX/72 - Hoverpad.asm"
Sound_73:	include "Sound/SFX/73 - Transporter.asm"
Sound_74:	include "Sound/SFX/74 - Tunnel Booster.asm"
Sound_75:	include "Sound/SFX/75 - Balloon Platform.asm"
Sound_76:	include "Sound/SFX/76 - Trap Door.asm"
Sound_77:	include "Sound/SFX/77 - Balloon.asm"
Sound_78:	include "Sound/SFX/78 - Gravity Machine.asm"
Sound_79:	include "Sound/SFX/79 - Lightning.asm"
Sound_7A:	include "Sound/SFX/7A - Boss Magma.asm"
Sound_7B:	include "Sound/SFX/7B - Small Bumpers.asm"
Sound_7C:	include "Sound/SFX/7C - Chain Tension.asm"
Sound_7D:	include "Sound/SFX/7D - Unknown Pump.asm"
Sound_7E:	include "Sound/SFX/7E - Ground Slide.asm"
Sound_7F:	include "Sound/SFX/7F - Frost Puff.asm"
Sound_80:	include "Sound/SFX/80 - Ice Spikes.asm"
Sound_81:	include "Sound/SFX/81 - Tube Launcher.asm"
Sound_82:	include "Sound/SFX/82 - Sand Splash.asm"
Sound_83:	include "Sound/SFX/83 - Bridge Collapse.asm"
Sound_84:	include "Sound/SFX/84 - Unknown Power-Up.asm"
Sound_85:	include "Sound/SFX/85 - Unknown Power-Down.asm"
Sound_86:	include "Sound/SFX/86 - Alarm.asm"
Sound_87:	include "Sound/SFX/87 - Mushroom Bounce.asm"
Sound_88:	include "Sound/SFX/88 - Pulley Move.asm"
Sound_89:	include "Sound/SFX/89 - Weather Machine.asm"
Sound_8A:	include "Sound/SFX/8A - Bouncy.asm"
Sound_8B:	include "Sound/SFX/8B - Chop Tree.asm"
Sound_8C:	include "Sound/SFX/8C - Chop Stuck.asm"
Sound_8D:	include "Sound/SFX/8D - Unknown Flutter.asm"
Sound_8E:	include "Sound/SFX/8E - Unknown Revving.asm"
Sound_8F:	include "Sound/SFX/8F - Door Open.asm"
Sound_90:	include "Sound/SFX/90 - Door Move.asm"
Sound_91:	include "Sound/SFX/91 - Door Close.asm"
Sound_92:	include "Sound/SFX/92 - Ghost Appear.asm"
Sound_93:	include "Sound/SFX/93 - Boss Recovery.asm"
Sound_94:	include "Sound/SFX/94 - Chain Tick.asm"
Sound_95:	include "Sound/SFX/95 - Boss Hand.asm"
Sound_96:	include "Sound/SFX/96 - Mecha Land.asm"
Sound_97:	include "Sound/SFX/97 - Enemy Breath.asm"
Sound_98:	include "Sound/SFX/98 - Boss Projectile.asm"
Sound_99:	include "Sound/SFX/99 - Unknown Plink.asm"
Sound_9A:	include "Sound/SFX/9A - Spring Latch.asm"
Sound_9B:	include "Sound/SFX/9B - Thump Boss (Sonic 3).asm"
Sound_9C:	include "Sound/SFX/9C - Super Emerald.asm"
Sound_9D:	include "Sound/SFX/9D - Targeting.asm"
Sound_9E:	include "Sound/SFX/9E - Clank.asm"
Sound_9F:	include "Sound/SFX/9F - Super Transform.asm"
Sound_A0:	include "Sound/SFX/A0 - Missile Shoot.asm"
Sound_A1:	include "Sound/SFX/A1 - Unknown Ominous.asm"
Sound_A2:	include "Sound/SFX/A2 - Floor Launcher.asm"
Sound_A3:	include "Sound/SFX/A3 - Gravity Lift.asm"
Sound_A4:	include "Sound/SFX/A4 - Mecha Transform.asm"
Sound_A5:	include "Sound/SFX/A5 - Unknown Rise.asm"
Sound_A6:	include "Sound/SFX/A6 - Launch Grab.asm"
Sound_A7:	include "Sound/SFX/A7 - Launch Ready.asm"
Sound_A8:	include "Sound/SFX/A8 - Energy Zap.asm"
Sound_A9:	include "Sound/SFX/A9 - Air Ding.asm"
Sound_AA:	include "Sound/SFX/AA - Bumper.asm"
Sound_AB:	include "Sound/SFX/AB - Spin Dash.asm"
Sound_AC:	include "Sound/SFX/AC - Continue.asm"
Sound_AD:	include "Sound/SFX/AD - Launch Go (Sonic 3).asm"
Sound_AE:	include "Sound/SFX/AE - Flipper.asm"
Sound_AF:	include "Sound/SFX/AF - Enter Special Stage.asm"
Sound_B0:	include "Sound/SFX/B0 - Register.asm"
Sound_B1:	include "Sound/SFX/B1 - Spring.asm"
Sound_B2:	include "Sound/SFX/B2 - Error.asm"
Sound_B3:	include "Sound/SFX/B3 - Big Ring.asm"
Sound_B4:	include "Sound/SFX/B4 - Explode.asm"
Sound_B5:	include "Sound/SFX/B5 - Diamonds.asm"
Sound_B6:	include "Sound/SFX/B6 - Dash.asm"
Sound_B7:	include "Sound/SFX/B7 - Slot Machine.asm"
Sound_B8:	include "Sound/SFX/B8 - Signpost.asm"
Sound_B9:	include "Sound/SFX/B9 - Ring Loss.asm"
Sound_BA:	include "Sound/SFX/BA - Flying.asm"
Sound_BB:	include "Sound/SFX/BB - Flying (Tired).asm"
Sound_BC:	include "Sound/SFX/BC - Slide Skid (Loud).asm"
Sound_BD:	include "Sound/SFX/BD - Large Ship.asm"
Sound_BE:	include "Sound/SFX/BE - Robotnik Siren.asm"
Sound_BF:	include "Sound/SFX/BF - Boss Rotate.asm"
Sound_C0:	include "Sound/SFX/C0 - Fan (Big).asm"
Sound_C1:	include "Sound/SFX/C1 - Fan (Small).asm"
Sound_C2:	include "Sound/SFX/C2 - Flamethrower (Loud).asm"
Sound_C3:	include "Sound/SFX/C3 - Gravity Tunnel.asm"
Sound_C4:	include "Sound/SFX/C4 - Boss Panic.asm"
Sound_C5:	include "Sound/SFX/C5 - Unknown Spin.asm"
Sound_C6:	include "Sound/SFX/C6 - Wave Hover.asm"
Sound_C7:	include "Sound/SFX/C7 - Cannon Turn.asm"
Sound_C8:	include "Sound/SFX/C8 - Slide Skid (Quiet).asm"
Sound_C9:	include "Sound/SFX/C9 - Spike Balls.asm"
Sound_CA:	include "Sound/SFX/CA - Light Tunnel.asm"
Sound_CB:	include "Sound/SFX/CB - Rumble.asm"
Sound_CC:	include "Sound/SFX/CC - Big Rumble.asm"
Sound_CD:	include "Sound/SFX/CD - Death Egg Rise (Loud).asm"
Sound_CE:	include "Sound/SFX/CE - Wind (Quiet).asm"
Sound_CF:	include "Sound/SFX/CF - Wind (Loud).asm"
Sound_D0:	include "Sound/SFX/D0 - Rising.asm"
Sound_D1:	include "Sound/SFX/D1 - Unknown Flutter 2.asm"
Sound_D2:	include "Sound/SFX/D2 - Gumball Tab.asm"
Sound_D3:	include "Sound/SFX/D3 - Death Egg Rise (Quiet).asm"
Sound_D4:	include "Sound/SFX/D4 - Turbine Hum.asm"
Sound_D5:	include "Sound/SFX/D5 - Lava Fall.asm"
Sound_D6:	include "Sound/SFX/D6 - Unknown Zap.asm"
Sound_D7:	include "Sound/SFX/D7 - Conveyor Platform.asm"
Sound_D8:	include "Sound/SFX/D8 - Unknown Saw.asm"
Sound_D9:	include "Sound/SFX/D9 - Magnetic Spike.asm"
Sound_DA:	include "Sound/SFX/DA - Leaf Blower.asm"
Sound_DB:	include "Sound/SFX/DB - Water Skid.asm"

	finishBank
