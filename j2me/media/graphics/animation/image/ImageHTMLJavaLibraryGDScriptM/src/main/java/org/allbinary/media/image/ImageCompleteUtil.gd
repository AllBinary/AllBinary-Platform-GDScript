# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageCompleteUtil
extends JObject

const jinterfaces_ImageCompleteUtil = " "
const jclassname_ImageCompleteUtil = "org.allbinary.media.image.ImageCompleteUtil"
var timeDelayHelper = null
var allTimeDelayHelper = null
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
    self.timeDelayHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(18000)
    self.allTimeDelayHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(120000)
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
    self.timeDelayHelper.setStartTime_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    waitForATime_3(image, name, self.timeDelayHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isReady_3(image, name, timeDelayHelper):
    var playnImage = image
    if ((not playnImage.getImage_0().isReady_0()) and ((playnImage.getImage_0().width_0() + playnImage.getImage_0().height_0()) == 0)):
        if timeDelayHelper.isTime_0():
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") + J.jstrs(name))))
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func waitForATime_3(image, name, timeDelayHelper):
    var playnImage = image
    while ((not playnImage.getImage_0().isReady_0()) and ((playnImage.getImage_0().width_0() + playnImage.getImage_0().height_0()) == 0)):
        if timeDelayHelper.isTime_0():
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") + J.jstrs(name))))
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func waitForAll_0():
    self.allTimeDelayHelper.setStartTime_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var hashtable = GameFeatureImageCacheFactory.getInstance_0().getHashtable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var objectArray = HashtableUtil.getInstance_0().getKeysAsArray_1(hashtable)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(objectArray)
    PreLogUtil.put_3((J.jstrs("Total: ") + J.jstr(size)), self, "waitForAll")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            waitForATime_3(hashtable.get_1(objectArray[index]), objectArray[index], self.allTimeDelayHelper)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

