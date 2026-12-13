# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name UpgradeSound
extends CompositeSound

const jinterfaces_UpgradeSound = " "
const jclassname_UpgradeSound = "org.allbinary.media.audio.UpgradeSound"
static var soundInterface = null
static func jget_soundInterface():
    jclinit_UpgradeSound()
    return soundInterface
static func jset_soundInterface(value):
    jclinit_UpgradeSound()
    soundInterface = value
    return value

static var jclinitstate_UpgradeSound = false
static func jclinit_UpgradeSound():
    if jclinitstate_UpgradeSound:
        return
    jclinitstate_UpgradeSound = true
    soundInterface = UpgradeSound.new().jinit_UpgradeSound_0()

func jfields_UpgradeSound():
    return self

func jinit_UpgradeSound_0():
    jclinit_UpgradeSound()
    super.jinit_CompositeSound_1("resource:/wav/upgrade.wav")
    self.jfields_UpgradeSound()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func getInstance_0():
    jclinit_UpgradeSound()
    return UpgradeSound.soundInterface

