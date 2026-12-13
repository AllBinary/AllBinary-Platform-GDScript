# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.zip
class_name ZipFileUtil
extends JObject

const jinterfaces_ZipFileUtil = " "
const jclassname_ZipFileUtil = "org.allbinary.logic.io.file.zip.ZipFileUtil"
var logUtil = null
var commonStrings = null
static var instance = null
static func jget_instance():
    jclinit_ZipFileUtil()
    return instance
static func jset_instance(value):
    jclinit_ZipFileUtil()
    instance = value
    return value

static var jclinitstate_ZipFileUtil = false
static func jclinit_ZipFileUtil():
    if jclinitstate_ZipFileUtil:
        return
    jclinitstate_ZipFileUtil = true
    instance = ZipFileUtil.new().jinit_ZipFileUtil_0()

func jfields_ZipFileUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ZipFileUtil_0():
    jclinit_ZipFileUtil()
    super.jinit_JObject_0()
    self.jfields_ZipFileUtil()
    return self

static func getInstance_0():
    jclinit_ZipFileUtil()
    return ZipFileUtil.instance

func create_2(outFilename, fileBasicArrayList):
    while true:
        var zipFile = AbFile.createAbFile_1(outFilename)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if zipFile.exists_0():
            zipFile.delete_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        zipFile.createNewFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var outputStream = ZipOutputStream.new().jinit_ZipOutputStream_1(AbFileOutputStream.createFromAbFile_1(zipFile))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var streamUtil = StreamUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var byteArray = J.jnewarray(16384, 0)
        var fileInputStream = null
        var size = fileBasicArrayList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var current = 0
        if true:
            var i = 0
            while (i < size):
                var file = fileBasicArrayList.get_1(i)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if file.isDirectory_0():
                    pass
                elif file.isFile_0():
                    stringBuffer.delete_2(0, stringBuffer.length_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.appendint_1(current)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" Creating Zip File Entry: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(file.getPath_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "create()")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    while true:
                        fileInputStream = AbFileInputStream.createFromAbFile_1(file)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        outputStream.putNextEntry_1(ZipEntry.new().jinit_ZipEntry_1(file.getPath_0()))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        streamUtil.get_3(fileInputStream, outputStream, byteArray)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        outputStream.closeEntry_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        streamUtil.close_1(fileInputStream)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        break
                    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                        var e = JThrowable.take()
                        self.logUtil.putF_3((J.jstrs("Skipping File (Probably Local): ") + J.jstrs(file.getPath_0())), self, "create()")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                current = J.jint(current + 1)
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        streamUtil.close_1(outputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "create", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func unzip_3(path, zipFile, fileName):
    var buffer = J.jnewarray(16384, 0)
    var inputStream = null
    while true:
        inputStream = ZipInputStream.new().jinit_ZipInputStream_1(AbFileInputStream.createFromAbFile_1(zipFile))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var zipEntry = [null]
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileUtil = FileUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        while true:
            zipEntry[0] = inputStream.getNextEntry_0()
            if not (((zipEntry[0]) != null)): break
            var entryName = zipEntry[0].getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if zipEntry[0].isDirectory_0():
                pass
            else:
                var entryFile = AbFile.createAbFile_1((J.jstrs(path) + J.jstrs(entryName)))
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("ZipEntry Name: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(entryName)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" isFile: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.appendboolean_1(entryFile.isFile_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" isDirectory: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.appendboolean_1(entryFile.isDirectory_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" getParent: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(entryFile.getParent_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "unzip")
                if JThrowable.any_pending and JThrowable.pending != null: break
                var dataOutputStream = DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(entryFile)
                if JThrowable.any_pending and JThrowable.pending != null: break
                fileUtil.write_3(inputStream, dataOutputStream, buffer)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            inputStream.closeEntry_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if true:
        StreamUtil.getInstance_0().close_1(inputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

