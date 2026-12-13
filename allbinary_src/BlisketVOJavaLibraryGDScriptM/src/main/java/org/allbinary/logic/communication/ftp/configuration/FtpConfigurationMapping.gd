# Generated Code Do Not Modify
# package org.allbinary.logic.communication.ftp.configuration
class_name FtpConfigurationMapping
extends JObject

const jinterfaces_FtpConfigurationMapping = " TableMappingInterface "
const jclassname_FtpConfigurationMapping = "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationMapping"
var ftpConfigurationInterface = null

func jfields_FtpConfigurationMapping():
    return self

func jinit_FtpConfigurationMapping_1(ftpConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_FtpConfigurationMapping()
    self.ftpConfigurationInterface = ftpConfigurationInterface
    return self

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(FtpConfigurationData.SERVER, self.ftpConfigurationInterface.getServer_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(FtpConfigurationData.USERNAME, self.ftpConfigurationInterface.getUserName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(FtpConfigurationData.PASSWORD, self.ftpConfigurationInterface.getPassword_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(FtpConfigurationData.PATH, self.ftpConfigurationInterface.getPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func getKey_0():
    return FtpConfigurationData.NAME

func toVector_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.ftpConfigurationInterface.getServer_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.ftpConfigurationInterface.getUserName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.ftpConfigurationInterface.getPassword_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.ftpConfigurationInterface.getPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

