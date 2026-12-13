# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name AlphaProcessor
extends ModifierBaseProcessor

const jinterfaces_AlphaProcessor = " "
const jclassname_AlphaProcessor = "org.allbinary.animation.image.AlphaProcessor"
static var instanceC = null
static func jget_instanceC():
    jclinit_AlphaProcessor()
    return instanceC
static func jset_instanceC(value):
    jclinit_AlphaProcessor()
    instanceC = value
    return value

static var jclinitstate_AlphaProcessor = false
static func jclinit_AlphaProcessor():
    if jclinitstate_AlphaProcessor:
        return
    jclinitstate_AlphaProcessor = true
    instanceC = AlphaProcessor.new().jinit_AlphaProcessor_0()

func jfields_AlphaProcessor():
    return self

func jinit_AlphaProcessor_0():
    jclinit_AlphaProcessor()
    super.jinit_ModifierBaseProcessor_0()
    self.jfields_AlphaProcessor()
    return self

static func getInstance_0():
    jclinit_AlphaProcessor()
    return AlphaProcessor.instanceC

func updateAlpha_5(imageModifierUtil, originalImage, imageToShow, index, alpha):
    imageModifierUtil.setAlpha_4(originalImage, imageToShow, index, alpha)
    if JThrowable.any_pending and JThrowable.pending != null: return

