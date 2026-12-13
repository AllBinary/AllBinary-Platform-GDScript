# Generated Code Do Not Modify
# package org.allbinary.business.installer
class_name InitializeCloud
extends JObject

const jinterfaces_InitializeCloud = " "
const jclassname_InitializeCloud = "org.allbinary.business.installer.InitializeCloud"
var logUtil = null
static var CLOUD = "cloud/"
static func jget_CLOUD():
    return CLOUD
static func jset_CLOUD(value):
    CLOUD = value
    return value
static var CLOUD_UPDATE = "cloudupdate/"
static func jget_CLOUD_UPDATE():
    return CLOUD_UPDATE
static func jset_CLOUD_UPDATE(value):
    CLOUD_UPDATE = value
    return value

func jfields_InitializeCloud():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InitializeCloud_0():
    super.jinit_JObject_0()
    self.jfields_InitializeCloud()
    pass
    return self

func initialize_5(cloud, overwriteNewer, overwriteAll, current, total):
    while true:
        if AbIOSystem.getInstance_0().isType_1("com.vobject.appengine.java.io"):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(cloud)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(PATH_GLOBALS.getInstance_0().DATA_PATH)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var path = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), StringUtil.getInstance_0().EMPTY_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var realPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), StringUtil.getInstance_0().EMPTY_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var file = AbFile.createAbFileFromAbPath_1(path)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var fileBasicArrayList = Directory.getInstance_0().search_2(file, true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = fileBasicArrayList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Searched: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(path.toFileSystemString_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" BasicArrayList: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(size)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var portion = (((int(J.jdiv(size, total) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var start = (((int(portion * current) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var end = (((int(start + portion) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if (end > size):
                end = size
            stringBuffer.append_1(" Section: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(start)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" - ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(end)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "initialize()")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var nextFile = null
            if true:
                var index = start
                while (index < end):
                    nextFile = fileBasicArrayList.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if nextFile.isDirectory_0():
                        pass
                    else:
                        FileUtil.getInstance_0().copyToCloud_6(nextFile, path, realPath, cloud, overwriteNewer, overwriteAll)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3("Copied Files To Cloud", self, "initialize()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4("Unable to copy installer files into cloud", self, "initialize()", e)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

