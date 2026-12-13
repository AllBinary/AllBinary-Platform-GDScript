# Generated Code Do Not Modify
# package org.allbinary.logic.communication.ftp.configuration
class_name FtpConfigurationView
extends JObject

const jinterfaces_FtpConfigurationView = " DomNodeInterface "
const jclassname_FtpConfigurationView = "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationView"
var ftpConfigurationInterface = null

func jfields_FtpConfigurationView():
    return self

func jinit_FtpConfigurationView_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_FtpConfigurationView()
    setFtpConfigurationInterface_1(FtpConfiguration.new().jinit_FtpConfiguration_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var chileNodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var server = DomNodeHelper.getTextNodeValue_2(FtpConfigurationData.SERVER, chileNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFtpConfigurationInterface_0().setServer_1(server)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var userName = DomNodeHelper.getTextNodeValue_2(FtpConfigurationData.USERNAME, chileNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFtpConfigurationInterface_0().setUserName_1(userName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var password = DomNodeHelper.getTextNodeValue_2(FtpConfigurationData.PASSWORD, chileNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFtpConfigurationInterface_0().setPassword_1(password)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var path = DomNodeHelper.getTextNodeValue_2(FtpConfigurationData.PATH, chileNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFtpConfigurationInterface_0().setPath_1(path)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_FtpConfigurationView_1_FtpConfigurationInterface(ftpConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_FtpConfigurationView()
    setFtpConfigurationInterface_1(ftpConfigurationInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    var ftpConfigurationMapping = FtpConfigurationMapping.new().jinit_FtpConfigurationMapping_1(getFtpConfigurationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = ftpConfigurationMapping.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNameValueNodes_3(document, FtpConfigurationData.NAME, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func getFtpConfigurationInterface_0():
    return self.ftpConfigurationInterface

func setFtpConfigurationInterface_1(ftpConfigurationInterface):
    self.ftpConfigurationInterface = ftpConfigurationInterface

