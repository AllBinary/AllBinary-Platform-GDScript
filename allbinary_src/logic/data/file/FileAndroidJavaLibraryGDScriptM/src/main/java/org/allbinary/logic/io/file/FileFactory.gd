# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
class_name FileFactory
extends JObject

const jinterfaces_FileFactory = " "
const jclassname_FileFactory = "org.allbinary.logic.io.file.FileFactory"
var context = null
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_FileFactory()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_FileFactory()
    SINGLETON = value
    return value

static var jclinitstate_FileFactory = false
static func jclinit_FileFactory():
    if jclinitstate_FileFactory:
        return
    jclinitstate_FileFactory = true
    SINGLETON = FileFactory.new().jinit_FileFactory_1(ResourceUtil.getInstance_0().getContext_0())

func jfields_FileFactory():
    return self

func jinit_FileFactory_1(context):
    jclinit_FileFactory()
    super.jinit_JObject_0()
    self.jfields_FileFactory()
    self.context = context
    return self

static func getInstance_0():
    jclinit_FileFactory()
    return FileFactory.SINGLETON

func isFile_1(path):
    while true:
        self.context.openFileInput_1(path)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "FileNotFoundException")):
        var e = JThrowable.take()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func getContext_0():
    return self.context

func getFile_1(filePath):
    return AbFile.createAbFileFromRawPath_1(filePath)

func getInstance_2(file, childFilePath):
    return AbFile.createAbFileWithChild_2(file, childFilePath)

