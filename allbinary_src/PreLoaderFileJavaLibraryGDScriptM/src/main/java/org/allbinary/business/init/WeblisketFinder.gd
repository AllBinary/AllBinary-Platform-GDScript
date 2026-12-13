# Generated Code Do Not Modify
# package org.allbinary.business.init
class_name WeblisketFinder
extends JObject

const jinterfaces_WeblisketFinder = " "
const jclassname_WeblisketFinder = "org.allbinary.business.init.WeblisketFinder"
var logUtil = null
var commonStrings = null
var subDirectory = null
static var instance = null
static func jget_instance():
    jclinit_WeblisketFinder()
    return instance
static func jset_instance(value):
    jclinit_WeblisketFinder()
    instance = value
    return value
static var KEY = "installerdata.dat"
static func jget_KEY():
    jclinit_WeblisketFinder()
    return KEY
static func jset_KEY(value):
    jclinit_WeblisketFinder()
    KEY = value
    return value

static var jclinitstate_WeblisketFinder = false
static func jclinit_WeblisketFinder():
    if jclinitstate_WeblisketFinder:
        return
    jclinitstate_WeblisketFinder = true
    instance = WeblisketFinder.new().jinit_WeblisketFinder_0()

func jfields_WeblisketFinder():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.subDirectory = SubDirectory.getInstance_0()
    return self

static func getInstance_0():
    jclinit_WeblisketFinder()
    return WeblisketFinder.instance

func jinit_WeblisketFinder_0():
    jclinit_WeblisketFinder()
    super.jinit_JObject_0()
    self.jfields_WeblisketFinder()
    pass
    return self

func findAll_1(path):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "findAll")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68516 = self.subDirectory.search_2(WeblisketFinder.KEY, AbFile.createAbFile_1(path))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68516
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "findAll", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "findAll", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstallationPath_1(file):
    while true:
        var filePath = file.getPath_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var end = J.s_indexOf_1(filePath, WeblisketFinder.KEY)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (end < 0):
            return J.jnil()
        var jreturnN69002 = J.s_substring_2(filePath, 0, end)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69002
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstallationPath", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func main_1(args):
    jclinit_WeblisketFinder()
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var vector = WeblisketFinder.getInstance_0().findAll_1(stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    System.out.println_1(vector.size_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

