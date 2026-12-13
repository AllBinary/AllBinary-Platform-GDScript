# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name BuildingSound
extends CompositeSound

const jinterfaces_BuildingSound = " "
const jclassname_BuildingSound = "org.allbinary.media.audio.BuildingSound"
static var soundInterface = null
static func jget_soundInterface():
    jclinit_BuildingSound()
    return soundInterface
static func jset_soundInterface(value):
    jclinit_BuildingSound()
    soundInterface = value
    return value

static var jclinitstate_BuildingSound = false
static func jclinit_BuildingSound():
    if jclinitstate_BuildingSound:
        return
    jclinitstate_BuildingSound = true
    soundInterface = BuildingSound.new().jinit_BuildingSound_0()

func jfields_BuildingSound():
    return self

func jinit_BuildingSound_0():
    jclinit_BuildingSound()
    super.jinit_CompositeSound_1("resource:/wav/building.wav")
    self.jfields_BuildingSound()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func getInstance_0():
    jclinit_BuildingSound()
    return BuildingSound.soundInterface

