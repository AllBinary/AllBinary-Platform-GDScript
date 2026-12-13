# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name DowngradeSound
extends CompositeSound

const jinterfaces_DowngradeSound = " "
const jclassname_DowngradeSound = "org.allbinary.media.audio.DowngradeSound"
static var soundInterface = null
static func jget_soundInterface():
    jclinit_DowngradeSound()
    return soundInterface
static func jset_soundInterface(value):
    jclinit_DowngradeSound()
    soundInterface = value
    return value

static var jclinitstate_DowngradeSound = false
static func jclinit_DowngradeSound():
    if jclinitstate_DowngradeSound:
        return
    jclinitstate_DowngradeSound = true
    soundInterface = DowngradeSound.new().jinit_DowngradeSound_0()

func jfields_DowngradeSound():
    return self

func jinit_DowngradeSound_0():
    jclinit_DowngradeSound()
    super.jinit_CompositeSound_1("resource:/wav/downgrade.wav")
    self.jfields_DowngradeSound()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func getInstance_0():
    jclinit_DowngradeSound()
    return DowngradeSound.soundInterface

