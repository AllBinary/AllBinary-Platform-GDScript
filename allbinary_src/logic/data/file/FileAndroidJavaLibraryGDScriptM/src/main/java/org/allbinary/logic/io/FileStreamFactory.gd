# Generated Code Do Not Modify
# package org.allbinary.logic.io
class_name FileStreamFactory
extends JObject

const jinterfaces_FileStreamFactory = " "
const jclassname_FileStreamFactory = "org.allbinary.logic.io.FileStreamFactory"
var context = null
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_FileStreamFactory()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_FileStreamFactory()
    SINGLETON = value
    return value

static var jclinitstate_FileStreamFactory = false
static func jclinit_FileStreamFactory():
    if jclinitstate_FileStreamFactory:
        return
    jclinitstate_FileStreamFactory = true
    SINGLETON = NullUtil.getInstance_0().NULL_OBJECT

func jfields_FileStreamFactory():
    return self

static func getInstance_0():
    jclinit_FileStreamFactory()
    if J.jsame(FileStreamFactory.SINGLETON, NullUtil.getInstance_0().NULL_OBJECT):
        FileStreamFactory.SINGLETON = FileStreamFactory.new().jinit_FileStreamFactory_1(ResourceUtil.getInstance_0().getContext_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return FileStreamFactory.SINGLETON

func jinit_FileStreamFactory_1(context):
    jclinit_FileStreamFactory()
    super.jinit_JObject_0()
    self.jfields_FileStreamFactory()
    self.context = context
    return self

func getFileInputStreamInstance_2(path, fileName):
    return AbFileInputStream.new().jinit_AbFileInputStream_1(getContext_0().openFileInput_1(fileName))

func getFileOutputStreamInstance_2(path, fileName):
    var context = getContext_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    context.deleteFile_1(fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return AbFileOutputStream.new().jinit_AbFileOutputStream_1(context.openFileOutput_2(fileName, 0))

func delete_2(path, fileName):
    getContext_0().deleteFile_1(fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getContext_0():
    return self.context

