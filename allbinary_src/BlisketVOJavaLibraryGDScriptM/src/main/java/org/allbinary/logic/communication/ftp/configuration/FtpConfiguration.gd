# Generated Code Do Not Modify
# package org.allbinary.logic.communication.ftp.configuration
class_name FtpConfiguration
extends JObject

const jinterfaces_FtpConfiguration = " FtpConfigurationInterface "
const jclassname_FtpConfiguration = "org.allbinary.logic.communication.ftp.configuration.FtpConfiguration"
var ftpServer = null
var ftpPath = null
var ftpUserName = null
var ftpPassword = null

func jfields_FtpConfiguration():
    return self

func jinit_FtpConfiguration_0():
    super.jinit_JObject_0()
    self.jfields_FtpConfiguration()
    pass
    return self

func jinit_FtpConfiguration_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_FtpConfiguration()
    self.ftpServer = hashMap.get_1(FtpConfigurationData.SERVER)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.ftpPath = hashMap.get_1(FtpConfigurationData.PATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.ftpUserName = hashMap.get_1(FtpConfigurationData.USERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.ftpPassword = hashMap.get_1(FtpConfigurationData.PASSWORD)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getServer_0():
    return self.ftpServer

func getPath_0():
    return self.ftpPath

func getUserName_0():
    return self.ftpUserName

func getPassword_0():
    return self.ftpPassword

func setServer_1(value):
    self.ftpServer = value

func setPath_1(value):
    self.ftpPath = value

func setUserName_1(value):
    self.ftpUserName = value

func setPassword_1(value):
    self.ftpPassword = value

