# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
class_name MusicStrings
extends JObject

const jinterfaces_MusicStrings = " "
const jclassname_MusicStrings = "org.allbinary.media.audio.music.MusicStrings"
var SONG_EXTRA = "SONG"
var LEFT_VOLUME = "LEFT_VOLUME"
var RIGHT_VOLUME = "RIGHT_VOLUME"
static var instance = null
static func jget_instance():
    jclinit_MusicStrings()
    return instance
static func jset_instance(value):
    jclinit_MusicStrings()
    instance = value
    return value

static var jclinitstate_MusicStrings = false
static func jclinit_MusicStrings():
    if jclinitstate_MusicStrings:
        return
    jclinitstate_MusicStrings = true
    instance = MusicStrings.new().jinit_MusicStrings_0()

func jfields_MusicStrings():
    return self

func jinit_MusicStrings_0():
    jclinit_MusicStrings()
    super.jinit_JObject_0()
    self.jfields_MusicStrings()
    return self

static func getInstance_0():
    jclinit_MusicStrings()
    return MusicStrings.instance

