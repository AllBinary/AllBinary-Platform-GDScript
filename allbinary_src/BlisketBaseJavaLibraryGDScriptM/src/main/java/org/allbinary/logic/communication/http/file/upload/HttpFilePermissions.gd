# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
class_name HttpFilePermissions
extends JObject

const jinterfaces_HttpFilePermissions = " "
const jclassname_HttpFilePermissions = "org.allbinary.logic.communication.http.file.upload.HttpFilePermissions"
var logUtil = null
var commonStrings = null
var file = null
var userRoles = null

func jfields_HttpFilePermissions():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.userRoles = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_HttpFilePermissions_1(fullPath):
    super.jinit_JObject_0()
    self.jfields_HttpFilePermissions()
    self.file = AbFile.createAbFileFromAbPath_1(AbPath.new().jinit_AbPath_2(fullPath.toFileSystemString_0(), FileUploadData.getInstance_0().FILE))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
        self.logUtil.putF_3((J.jstrs("Loading Privileges: ") + J.jstrs(fullPath.toFileSystemString_0())), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if isFile_0():
        self.userRoles.add_1(BasicUserRoleFactory.getInstance_0().ADMINISTRATOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
        self.logUtil.putF_3((J.jstrs("User Roles: ") + J.jstr(self.userRoles)), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isFile_0():
    return self.file.isFile_0()

func getUserRoles_0():
    return self.userRoles

