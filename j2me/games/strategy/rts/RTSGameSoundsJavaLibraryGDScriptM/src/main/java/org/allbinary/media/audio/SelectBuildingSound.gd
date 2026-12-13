# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name SelectBuildingSound
extends CompositeSound

const jinterfaces_SelectBuildingSound = " "
const jclassname_SelectBuildingSound = "org.allbinary.media.audio.SelectBuildingSound"
static var soundInterface = null
static func jget_soundInterface():
    jclinit_SelectBuildingSound()
    return soundInterface
static func jset_soundInterface(value):
    jclinit_SelectBuildingSound()
    soundInterface = value
    return value

static var jclinitstate_SelectBuildingSound = false
static func jclinit_SelectBuildingSound():
    if jclinitstate_SelectBuildingSound:
        return
    jclinitstate_SelectBuildingSound = true
    soundInterface = SelectBuildingSound.new().jinit_SelectBuildingSound_0()

func jfields_SelectBuildingSound():
    return self

func jinit_SelectBuildingSound_0():
    jclinit_SelectBuildingSound()
    super.jinit_CompositeSound_1("resource:/wav/select_building.wav")
    self.jfields_SelectBuildingSound()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func getInstance_0():
    jclinit_SelectBuildingSound()
    return SelectBuildingSound.soundInterface

