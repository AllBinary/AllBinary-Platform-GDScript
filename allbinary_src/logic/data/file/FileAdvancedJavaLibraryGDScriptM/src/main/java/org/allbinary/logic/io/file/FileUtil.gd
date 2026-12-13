# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
class_name FileUtil
extends JObject

const jinterfaces_FileUtil = " "
const jclassname_FileUtil = "org.allbinary.logic.io.file.FileUtil"
var logUtil = null
var directory = null
var logConfigTypeFactory = null
var commonStrings = null
var streamUtil = null
var WRITE_LABEL = "Write file: "
var DATA_LABEL = " data: "
var WRITE_METHOD = "write"
static var instance = null
static func jget_instance():
    jclinit_FileUtil()
    return instance
static func jset_instance(value):
    jclinit_FileUtil()
    instance = value
    return value

static var jclinitstate_FileUtil = false
static func jclinit_FileUtil():
    if jclinitstate_FileUtil:
        return
    jclinitstate_FileUtil = true
    instance = FileUtil.new().jinit_FileUtil_0()

func jfields_FileUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.directory = Directory.getInstance_0()
    self.logConfigTypeFactory = LogConfigTypeFactory.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.streamUtil = StreamUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_FileUtil()
    return FileUtil.instance

func jinit_FileUtil_0():
    jclinit_FileUtil()
    super.jinit_JObject_0()
    self.jfields_FileUtil()
    pass
    return self

func write_2_InputStream_AbFile(inputStream, file):
    var dataOutputStream = DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(file)
    if JThrowable.any_pending and JThrowable.pending != null: return
    write_2_InputStream_AbDataOutputStream(inputStream, dataOutputStream)
    if JThrowable.any_pending and JThrowable.pending != null: return

func write_2_InputStream_AbDataOutputStream(inputStream, dataOutputStream):
    while true:
        dataOutputStream = StreamUtil.getInstance_0().get_3(inputStream, dataOutputStream, J.jnewarray(16384, 0))
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.flush_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if true:
        StreamUtil.getInstance_0().close_1(dataOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func write_3(inputStream, dataOutputStream, buffer):
    while true:
        dataOutputStream = StreamUtil.getInstance_0().get_3(inputStream, dataOutputStream, buffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.flush_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if true:
        StreamUtil.getInstance_0().close_1(dataOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func copy_2_AbFileInputStream_AbDataOutputStream(dataInputStream, dataOutputStream):
    while true:
        dataOutputStream = StreamUtil.getInstance_0().get_3(dataInputStream, dataOutputStream, J.jnewarray(16384, 0))
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.flush_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if true:
        StreamUtil.getInstance_0().close_1(dataOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
        StreamUtil.getInstance_0().close_1(dataInputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func fixPath_4(file, path, realPath, cloud):
    var beginIndex = (((int(J.s_indexOf_1(file.getPath_0(), cloud) + J.s_length_0(cloud)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var endIndex = J.s_indexOf_1(file.getPath_0(), file.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var fixedPathString = (J.jstrs(realPath.toFileSystemString_0()) + J.jstrs(J.s_substring_2(file.getPath_0(), beginIndex, endIndex)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var fixedPath = AbPath.new().jinit_AbPath_2(fixedPathString, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.directory.create_1(fixedPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var string = fixedPath.toFileSystemString_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
        self.logUtil.putF_3(string, self, "fixPath")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var outPath = AbPath.new().jinit_AbPath_2(string, file.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return outPath

func copyToCloud_4_AbFile_AbPath_AbPath_String(file, path, realPath, cloud):
    copyToCloud_6(file, path, realPath, cloud, false, false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func copyToCloud_6(file, path, realPath, cloud, overwriteNewer, overwriteAll):
    while true:
        var outPath = fixPath_4(file, path, realPath, cloud)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var outFile = AbFile.createAbFileFromAbPath_1(outPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not copyPrepare_4(file, outFile, overwriteNewer, overwriteAll)):
            return
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("Out File: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(outFile.getPath_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" In File: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(file.getPath_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" to cloud.")
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), "copyToCloud")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var dataOutputStream = DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(outFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileInputStream = AbFileLocalInputStream.new().jinit_AbFileLocalInputStream_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: break
        copy_2_AbFileInputStream_AbDataOutputStream(fileInputStream, dataOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILEERROR):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1("Error Copying File File: ")
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(J.d_toString_0(file))
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(" to cloud.")
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.put_4(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), "copyToCloud", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func copyToCloud_2(file, outFile):
    copyToCloud_4_AbFile_AbFile_boolean_boolean(file, outFile, false, false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func copyToCloud_4_AbFile_AbFile_boolean_boolean(file, outFile, overwriteNewer, overwriteAll):
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not copyPrepare_4(file, outFile, overwriteNewer, overwriteAll)):
            return
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("Out File: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(outFile.getPath_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" In File: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(file.getPath_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" to cloud.")
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), "copyToCloud")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var dataOutputStream = DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(outFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileInputStream = AbFileLocalInputStream.new().jinit_AbFileLocalInputStream_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: break
        copy_2_AbFileInputStream_AbDataOutputStream(fileInputStream, dataOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILEERROR):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1("Error Copying File File: ")
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(J.d_toString_0(file))
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(" to cloud.")
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.put_4(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), "copyToCloud", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func copyPrepare_4(fromFile, toFile, overwriteNewer, overwriteAll):
    if toFile.exists_0():
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if overwriteAll:
            if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: return false
                stringBuffer.append_1("Overwriting File: ")
                if JThrowable.any_pending and JThrowable.pending != null: return false
                stringBuffer.append_1(toFile.getPath_0())
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), "copyFile")
                if JThrowable.any_pending and JThrowable.pending != null: return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            toFile.delete_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            toFile.createNewFile_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
        elif ((toFile.lastModified_0() < fromFile.lastModified_0()) and overwriteNewer):
            if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: return false
                stringBuffer.append_1("Newer by: ")
                if JThrowable.any_pending and JThrowable.pending != null: return false
                stringBuffer.appendlong_1((fromFile.lastModified_0() - toFile.lastModified_0()))
                if JThrowable.any_pending and JThrowable.pending != null: return false
                stringBuffer.append_1("ms ")
                if JThrowable.any_pending and JThrowable.pending != null: return false
                stringBuffer.append_1("Copying File: ")
                if JThrowable.any_pending and JThrowable.pending != null: return false
                stringBuffer.append_1(toFile.getPath_0())
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), "copyFile")
                if JThrowable.any_pending and JThrowable.pending != null: return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            toFile.delete_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            toFile.createNewFile_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: return false
                stringBuffer.append_1("File Already Exists")
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if overwriteNewer:
                    stringBuffer.append_1(" And Is Not Older")
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                else:
                    stringBuffer.append_1(" And Not A In Overwrite Mode")
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                if JThrowable.any_pending and JThrowable.pending != null: return false
                stringBuffer.append_1(CommonLabels.getInstance_0().COLON_SEP)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                stringBuffer.append_1(toFile.getPath_0())
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), "copyFile")
                if JThrowable.any_pending and JThrowable.pending != null: return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
    else:
        toFile.createNewFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func copyFile_2(fromFile, toFile):
    copyFile_4(fromFile, toFile, false, false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func copyFile_4(fromFile, toFile, overwriteNewer, overwriteAll):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Copying ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendlong_1(fromFile.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" bytes from File: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(fromFile.getPath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" to: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(toFile.getPath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), "copyFile")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not copyPrepare_4(fromFile, toFile, overwriteNewer, overwriteAll)):
            return
        if JThrowable.any_pending and JThrowable.pending != null: break
        var dataOutputStream = DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(toFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileInputStream = AbFileInputStream.createFromAbFile_1(fromFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        copy_2_AbFileInputStream_AbDataOutputStream(fileInputStream, dataOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILEERROR):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1("Error Copying File fromFile: ")
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(J.d_toString_0(fromFile))
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(" to: ")
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(J.d_toString_0(toFile))
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.put_4(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), "copyFile", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func getNewDirectory_1(fromFile):
    jclinit_FileUtil()
    var newDirectory = fromFile.getPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var separatorChar = FilePathData.getInstance_0().PATH_START
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if AbIOSystem.getInstance_0().isType_1("com.vobject.appengine.java.io"):
        separatorChar = AbPathData.getInstance_0().SEPARATOR
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var lastIndex = J.s_lastIndexOf_1(newDirectory, separatorChar)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (lastIndex >= J.s_length_0(newDirectory)):
        newDirectory = J.s_substring_2(newDirectory, 0, (((int(J.s_length_0(newDirectory) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        lastIndex = J.s_lastIndexOf_1(newDirectory, separatorChar)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.s_substring_2(newDirectory, lastIndex, J.s_length_0(newDirectory))

func copyDirectoryPortion_6(fromDirectoryAbPath, toDirectoryAbPath, overwriteNewer, overwriteAll, current, total):
    var file = AbFile.createAbFileFromAbPath_1(fromDirectoryAbPath)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not file.isDirectory_0()):
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Not a directory: ") + J.jstrs(file.getPath_0()))))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var fileList = self.directory.search_2(file, true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = fileList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Searched: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(file.getPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Total: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(size)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var portion = (((int(J.jdiv(size, total) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var start = (((int(portion * current) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var end = (((int(start + portion) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (end > size):
        end = size
    stringBuffer.append_1(" Section: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(start)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" - ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(end)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), "copySomeFilesToDirectory()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var nextFile = null
    if true:
        var index = start
        while (index < end):
            nextFile = fileList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if nextFile.isDirectory_0():
                pass
            else:
                var path = AbPath.new().jinit_AbPath_2(nextFile.getPath_0(), StringUtil.getInstance_0().EMPTY_STRING).getPath_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                var beginIndex = J.s_length_0(fromDirectoryAbPath.getPath_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (J.s_indexOf_1(path, URLGLOBALS.getWebappPath_0()) < 0):
                    beginIndex = (((int(beginIndex - J.s_length_0(AbPath.new().jinit_AbPath_2(URLGLOBALS.getWebappPath_0(), StringUtil.getInstance_0().EMPTY_STRING).getPath_0())) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                var newPath = (J.jstrs(toDirectoryAbPath.toFileSystemString_0()) + J.jstrs(J.s_substring_1(path, beginIndex)))
                if JThrowable.any_pending and JThrowable.pending != null: return
                var toFile = AbFile.createAbFileFromAbPath_1(AbPath.new().jinit_AbPath_2(newPath, StringUtil.getInstance_0().EMPTY_STRING))
                if JThrowable.any_pending and JThrowable.pending != null: return
                copyFile_4(nextFile, toFile, overwriteNewer, overwriteAll)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func copyDirectory_2(fromFile, to):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Copying Directory from: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(fromFile.getPath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" to: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(to.getPath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), "copyDirectory")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var newDirectory = FileUtil.getNewDirectory_1(fromFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var newDirectoryAbPath = AbPath.new().jinit_AbPath_2((J.jstrs((J.jstrs(to.getPath_0()) + J.jstrs(AbPathData.getInstance_0().SEPARATOR))) + J.jstrs(newDirectory)), StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not self.directory.create_1(newDirectoryAbPath)):
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Failed to create directory: ") + J.jstr(newDirectoryAbPath))))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileArray = FileWrapperUtil.wrapFiles_1(fromFile.listFiles_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(fileArray)
        if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Copying ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(size)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" files from: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(fromFile.getPath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" to: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(to.getPath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), "copyDirectory")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var file = null
        if true:
            var index = 0
            while (index < size):
                file = fileArray[index]
                if file.isFile_0():
                    copyFile_2(file, AbFile.createAbFilePathAndName_2(J.d_toString_0(newDirectoryAbPath), file.getName_0()))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif file.isDirectory_0():
                    copyDirectory_2(file, AbFile.createAbFileFromAbPath_1(newDirectoryAbPath))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    JThrowable.jraise(Exception.new().jinit_Exception_1("File Copy Error"))
                    break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILEERROR):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1("Error Copying Directory fromFile: ")
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(J.d_toString_0(fromFile))
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(" to: ")
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(J.d_toString_0(to))
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.put_4(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), "copyDirectory", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func copy_2_AbPath_AbPath(fromAbPath, to):
    var COPY = "copy"
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Copying AbPaths from: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(J.d_toString_0(fromAbPath))
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" to: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(J.d_toString_0(to))
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), COPY)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (fromAbPath == null):
            JThrowable.jraise(Exception.new().jinit_Exception_1("Cannot Copy From A Null Location"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (to == null):
            JThrowable.jraise(Exception.new().jinit_Exception_1("Cannot Copy To A Null Location"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fromLocationFile = AbFile.createAbFileFromAbPath_1(fromAbPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var toLocationFile = AbFile.createAbFileFromAbPath_1(to)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if fromLocationFile.isFile_0():
            if toLocationFile.isDirectory_0():
                var file = AbFile.createAbFileWithChild_2(toLocationFile, fromLocationFile.getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                copyFile_2(fromLocationFile, file)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
                    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1("Copied file=")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(fromLocationFile.getName_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" from: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(fromLocationFile.getPath_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" to: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(toLocationFile.getPath_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.logUtil.putF_3(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), COPY)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                copyFile_2(fromLocationFile, toLocationFile)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
                    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1("Copied file with new name ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" from: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(fromLocationFile.getPath_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" to: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(toLocationFile.getPath_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.logUtil.putF_3(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), COPY)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (fromLocationFile.isDirectory_0() and toLocationFile.isDirectory_0()):
            if J.jsame(J.s_charAt_1(fromAbPath.toFileSystemString_0(), (((int(J.s_length_0(fromAbPath.toFileSystemString_0()) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), File.separatorChar):
                if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
                    self.logUtil.putF_3("Copying subdirectories", FileUtil.getInstance_0(), COPY)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var fileArray = FileWrapperUtil.wrapFiles_1(fromLocationFile.listFiles_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                if true:
                    var index = 0
                    while (index < J.jlen(fileArray)):
                        var file = fileArray[index]
                        if file.isFile_0():
                            var aFile = AbFile.createAbFileWithChild_2(toLocationFile, file.getName_0())
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            copyFile_2(file, aFile)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        elif file.isDirectory_0():
                            copyDirectory_2(file, toLocationFile)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        else:
                            JThrowable.jraise(Exception.new().jinit_Exception_1("File Copy Error"))
                            break
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        index = J.jint(index + 1)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
                    self.logUtil.putF_3("Copied subdirectories", FileUtil.getInstance_0(), COPY)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
                    self.logUtil.putF_3("Copyinhg directory", FileUtil.getInstance_0(), COPY)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                copyDirectory_2(fromLocationFile, toLocationFile)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILE):
                    self.logUtil.putF_3("Copied directory", FileUtil.getInstance_0(), COPY)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(self.logConfigTypeFactory.FILEERROR):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            stringBuffer.append_1("Error Copying fromAbPath: ")
            if JThrowable.any_pending and JThrowable.pending != null: return false
            stringBuffer.append_1(J.d_toString_0(fromAbPath))
            if JThrowable.any_pending and JThrowable.pending != null: return false
            stringBuffer.append_1(" to: ")
            if JThrowable.any_pending and JThrowable.pending != null: return false
            stringBuffer.append_1(J.d_toString_0(to))
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.logUtil.put_4(J.d_toString_0(stringBuffer), FileUtil.getInstance_0(), COPY, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        JThrowable.jraise(e)
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func shouldSkip_2(file, skipFiles):
    var size = J.jlen(skipFiles)
    var skipFile = null
    if true:
        var index = 0
        while (index < size):
            skipFile = skipFiles[index]
            if (J.s_compareTo_1(file.getPath_0(), skipFile) == 0):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func write_2_String_String(filePath, string):
    var dataOutputStream = null
    while true:
        PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.WRITE_LABEL).append_1(filePath).append_1(self.DATA_LABEL).append_1(string)), self, self.WRITE_METHOD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileInputStreamFactory = FileStreamFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance_2(StringUtil.getInstance_0().EMPTY_STRING, filePath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream = AbDataOutputStream.new().jinit_AbDataOutputStream_1(fileOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.write_3(J.s_getBytes_0(string), 0, J.s_length_0(string))
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.flush_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if true:
        StreamUtil.getInstance_0().close_1(dataOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func loadFileAsList_3(file, max, byteArray1):
    return FileUtil2.getInstance_0().loadFileAsList_3(file, max, byteArray1)

