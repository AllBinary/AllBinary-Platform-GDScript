# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageWaitCompleteUtil
extends ImageCompleteUtil

const jinterfaces_ImageWaitCompleteUtil = " "
const jclassname_ImageWaitCompleteUtil = "org.allbinary.media.image.ImageWaitCompleteUtil"
var logUtil = null
var timeDelayHelper = null
var allTimeDelayHelper = null

func jfields_ImageWaitCompleteUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.timeDelayHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(18000)
    self.allTimeDelayHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(120000)
    return self

func jinit_ImageWaitCompleteUtil_0():
    super.jinit_ImageCompleteUtil_0()
    self.jfields_ImageWaitCompleteUtil()
    pass
    return self

func waitForImage_2(image, name):
    self.timeDelayHelper.setStartTimeTNT_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    waitForATime_3(image, name, self.timeDelayHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return

func handleTimeout_1(name):
    if self.timeDelayHelper.isTimeTNT_0():
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") + J.jstrs(name))))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func waitForATime_3(image, name, timeDelayHelper):
    var playnImage = image
    var playnCoreImage = playnImage.getImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    while ((not playnCoreImage.isReady_0()) or ((playnCoreImage.width_0() + playnCoreImage.height_0()) <= 0)):
        if timeDelayHelper.isTimeTNT_0():
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") + J.jstrs(name))))
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not image.isReady_0()):
        image.init_1(image.getImage_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func waitForAll_0():
    self.allTimeDelayHelper.setStartTimeTNT_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var hashtable = GameFeatureImageCacheFactory.getInstance_0().getHashtableP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var objectArray = HashtableUtil.getInstance_0().getKeysAsArray_1(hashtable)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(objectArray)
    PreLogUtil.put_3((J.jstrs("Image Total: ") + J.jstr(size)), self, "waitForAll")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            waitForATime_3(hashtable.get_1(objectArray[index]), objectArray[index], self.allTimeDelayHelper)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

