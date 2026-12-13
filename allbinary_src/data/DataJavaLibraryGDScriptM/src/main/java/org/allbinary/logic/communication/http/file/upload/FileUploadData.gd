# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
class_name FileUploadData
extends JObject

const jinterfaces_FileUploadData = " "
const jclassname_FileUploadData = "org.allbinary.logic.communication.http.file.upload.FileUploadData"
var FILE = "download_file_permissions.xml"
var UPLOAD_TO_FILE_PATH = "FILE_UPLOAD_UPLOAD_TO_FILE_PATH"
var FILE_DATA = "FILE_UPLOAD_FILE_DATA"
static var instance = null
static func jget_instance():
    jclinit_FileUploadData()
    return instance
static func jset_instance(value):
    jclinit_FileUploadData()
    instance = value
    return value

static var jclinitstate_FileUploadData = false
static func jclinit_FileUploadData():
    if jclinitstate_FileUploadData:
        return
    jclinitstate_FileUploadData = true
    instance = FileUploadData.new().jinit_FileUploadData_0()

func jfields_FileUploadData():
    return self

func jinit_FileUploadData_0():
    jclinit_FileUploadData()
    super.jinit_JObject_0()
    self.jfields_FileUploadData()
    return self

static func getInstance_0():
    jclinit_FileUploadData()
    return FileUploadData.instance

