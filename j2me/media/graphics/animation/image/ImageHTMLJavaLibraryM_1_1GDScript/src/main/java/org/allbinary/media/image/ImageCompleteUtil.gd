# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageCompleteUtil
extends JObject

const jinterfaces_ImageCompleteUtil = " "
const jclassname_ImageCompleteUtil = "org.allbinary.media.image.ImageCompleteUtil"
var ISREADY = "isReady"
var COMPLETE = "Image loading complete for: "
static var instance = null
static func jget_instance():
    jclinit_ImageCompleteUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageCompleteUtil()
    instance = value
    return value

static var jclinitstate_ImageCompleteUtil = false
static func jclinit_ImageCompleteUtil():
    if jclinitstate_ImageCompleteUtil:
        return
    jclinitstate_ImageCompleteUtil = true
    instance = ImageCompleteUtil.new().jinit_ImageCompleteUtil_0()

func jfields_ImageCompleteUtil():
    return self

func jinit_ImageCompleteUtil_0():
    jclinit_ImageCompleteUtil()
    super.jinit_JObject_0()
    self.jfields_ImageCompleteUtil()
    return self

static func getInstance_0():
    jclinit_ImageCompleteUtil()
    return ImageCompleteUtil.instance

func waitForImage_2(image, name):
    pass

func isReady_3(image, name, timeDelayHelper):
    var playnImage = image
    var playnCoreImage = playnImage.getImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((not playnCoreImage.isReady_0()) or ((playnCoreImage.width_0() + playnCoreImage.height_0()) <= 0)):
        handleTimeout_1(name)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not image.isReady_0()):
        image.init_1(image.getImage_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not image.isReady_0()):
            PreLogUtil.put_3((J.jstrs("Waiting for Not Ready Image: ") + J.jstrs(image.getName_0())), self, self.ISREADY)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    PreLogUtil.put_3((J.jstrs(self.COMPLETE) + J.jstrs(image.getName_0())), self, commonStrings.SUCCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func handleTimeout_1(name):
    pass

func waitForAll_0():
    pass

