# Generated Code Do Not Modify
# package org.allbinary.business.init
class_name InitInfo
extends JObject

const jinterfaces_InitInfo = " "
const jclassname_InitInfo = "org.allbinary.business.init.InitInfo"
var TESTING = "TESTING"
var MAINPATH = "MAINPATH"
var TESTHTMLPATH = "TESTHTMLPATH"
var testing = null
var mainPath = null
var testHtmlPath = null
var hasRead = false
static var instance = null
static func jget_instance():
    jclinit_InitInfo()
    return instance
static func jset_instance(value):
    jclinit_InitInfo()
    instance = value
    return value

static var jclinitstate_InitInfo = false
static func jclinit_InitInfo():
    if jclinitstate_InitInfo:
        return
    jclinitstate_InitInfo = true
    instance = InitInfo.new().jinit_InitInfo_0()

func jfields_InitInfo():
    return self

static func getInstance_0():
    jclinit_InitInfo()
    return InitInfo.instance

func jinit_InitInfo_0():
    jclinit_InitInfo()
    super.jinit_JObject_0()
    self.jfields_InitInfo()
    pass
    return self

func set_0():
    while true:
        var initInfoEntity = InitInfoEntity.new().jinit_InitInfoEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADER):
            PreLogUtil.put_3("created entity", "InitInfo", "set()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not initInfoEntity.is__0()):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADER):
                PreLogUtil.put_3("adding", "InitInfo", "set()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            initInfoEntity.add_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADER):
                PreLogUtil.put_3("update", "InitInfo", "set()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            initInfoEntity.update_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.hasRead = false
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            PreLogUtil.putOE_4("error", "InitInfo", "set()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func set_1(hashMap):
    while true:
        self.testing = hashMap.get_1(self.TESTING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.mainPath = AbPath.new().jinit_AbPath_2(hashMap.get_1(self.MAINPATH), StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.testHtmlPath = AbPath.new().jinit_AbPath_2(hashMap.get_1(self.TESTHTMLPATH), StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            PreLogUtil.putOE_4("error", "InitInfo", "set()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func get_0():
    while true:
        self.testing = null
        self.mainPath = null
        self.testHtmlPath = null
        var initInfoEntity = InitInfoEntity.new().jinit_InitInfoEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        initInfoEntity.get_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            PreLogUtil.putOE_4("error", "InitInfo", "set()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setHasRead_1(value):
    self.hasRead = value

func updateIfNeeded_0():
    while true:
        if (not self.hasRead):
            self.hasRead = true
            get_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            PreLogUtil.putOE_4("error", "InitInfo", "updateIfNeeded()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isTesting_0():
    while true:
        updateIfNeeded_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69534 = BooleanUtil.getInstance_0().getFromString_1(self.testing)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69534
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            PreLogUtil.putOE_4("error", "InitInfo", "updateIfNeeded()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func getTesting_0():
    updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.testing

func getTestHtmlPath_0():
    updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.testHtmlPath != null):
        return J.d_toString_0(self.testHtmlPath)
    else:
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getMainPath_0():
    updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.mainPath != null):
        return J.d_toString_0(self.mainPath)
    else:
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func setTesting_1(value):
    self.testing = value

func setTestHtmlPath_1(value):
    self.testHtmlPath = value

func setMainPath_1(value):
    self.mainPath = value

func isMainPathValid_1(abPath):
    return true

func isTestHtmlPathValid_1(abPath):
    return true

func isTestingValid_1(testing):
    return BooleanUtil.getInstance_0().isStringBoolean_1(testing)

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.TESTING, getTesting_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.MAINPATH, getMainPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.TESTHTMLPATH, getTestHtmlPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

