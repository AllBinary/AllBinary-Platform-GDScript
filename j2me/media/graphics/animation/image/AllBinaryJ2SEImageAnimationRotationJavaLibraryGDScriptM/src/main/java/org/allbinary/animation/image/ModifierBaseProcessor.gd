# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name ModifierBaseProcessor
extends JObject

const jinterfaces_ModifierBaseProcessor = " "
const jclassname_ModifierBaseProcessor = "org.allbinary.animation.image.ModifierBaseProcessor"
static var instance = null
static func jget_instance():
    jclinit_ModifierBaseProcessor()
    return instance
static func jset_instance(value):
    jclinit_ModifierBaseProcessor()
    instance = value
    return value

static var jclinitstate_ModifierBaseProcessor = false
static func jclinit_ModifierBaseProcessor():
    if jclinitstate_ModifierBaseProcessor:
        return
    jclinitstate_ModifierBaseProcessor = true
    instance = ModifierBaseProcessor.new().jinit_ModifierBaseProcessor_0()

func jfields_ModifierBaseProcessor():
    return self

func jinit_ModifierBaseProcessor_0():
    jclinit_ModifierBaseProcessor()
    super.jinit_JObject_0()
    self.jfields_ModifierBaseProcessor()
    return self

static func getInstance_0():
    jclinit_ModifierBaseProcessor()
    return ModifierBaseProcessor.instance

func updateColor_5(imageModifierUtil, originalImage, imageToShow, index, basicColor):
    pass

func updateAlpha_5(imageModifierUtil, originalImage, imageToShow, index, alpha):
    pass

