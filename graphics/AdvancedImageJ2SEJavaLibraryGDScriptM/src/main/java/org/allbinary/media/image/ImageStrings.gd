# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageStrings
extends JObject

const jinterfaces_ImageStrings = " "
const jclassname_ImageStrings = "org.allbinary.media.image.ImageStrings"
var PNG = "PNG"
var PNG_EXTENSION = ".png"
static var instance = null
static func jget_instance():
    jclinit_ImageStrings()
    return instance
static func jset_instance(value):
    jclinit_ImageStrings()
    instance = value
    return value

static var jclinitstate_ImageStrings = false
static func jclinit_ImageStrings():
    if jclinitstate_ImageStrings:
        return
    jclinitstate_ImageStrings = true
    instance = ImageStrings.new().jinit_ImageStrings_0()

func jfields_ImageStrings():
    return self

func jinit_ImageStrings_0():
    jclinit_ImageStrings()
    super.jinit_JObject_0()
    self.jfields_ImageStrings()
    return self

static func getInstance_0():
    jclinit_ImageStrings()
    return ImageStrings.instance

