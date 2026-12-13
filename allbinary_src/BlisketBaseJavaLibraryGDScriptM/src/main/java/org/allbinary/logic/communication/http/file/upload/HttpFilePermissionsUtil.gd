# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
class_name HttpFilePermissionsUtil
extends JObject

const jinterfaces_HttpFilePermissionsUtil = " "
const jclassname_HttpFilePermissionsUtil = "org.allbinary.logic.communication.http.file.upload.HttpFilePermissionsUtil"
static var instance = null
static func jget_instance():
    jclinit_HttpFilePermissionsUtil()
    return instance
static func jset_instance(value):
    jclinit_HttpFilePermissionsUtil()
    instance = value
    return value

static var jclinitstate_HttpFilePermissionsUtil = false
static func jclinit_HttpFilePermissionsUtil():
    if jclinitstate_HttpFilePermissionsUtil:
        return
    jclinitstate_HttpFilePermissionsUtil = true
    instance = HttpFilePermissionsUtil.new().jinit_HttpFilePermissionsUtil_0()

func jfields_HttpFilePermissionsUtil():
    return self

func jinit_HttpFilePermissionsUtil_0():
    jclinit_HttpFilePermissionsUtil()
    super.jinit_JObject_0()
    self.jfields_HttpFilePermissionsUtil()
    return self

static func getInstance_0():
    jclinit_HttpFilePermissionsUtil()
    return HttpFilePermissionsUtil.instance

func create_1(path):
    var file = AbFile.createAbFileFromAbPath_1(path)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not file.isFile_0()):
        file.createNewFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

