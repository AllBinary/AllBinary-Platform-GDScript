# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
class_name UserEmailEventConfigurationView
extends JObject

const jinterfaces_UserEmailEventConfigurationView = " DomNodeInterface "
const jclassname_UserEmailEventConfigurationView = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationView"
var userEmailEventConfigurationInterface = null

func jfields_UserEmailEventConfigurationView():
    return self

func jinit_UserEmailEventConfigurationView_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_UserEmailEventConfigurationView()
    var childNodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var name = DomNodeHelper.getTextNodeValue_2(UserEmailEventConfigurationData.NAME, childNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    hashMap.put_2(UserEmailEventConfigurationData.NAME, name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var eventListenerClassPath = DomNodeHelper.getTextNodeValue_2(UserEmailEventConfigurationData.LISTENER_CLASSPATH, childNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    hashMap.put_2(UserEmailEventConfigurationData.LISTENER_CLASSPATH, eventListenerClassPath)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setUserEmailEventConfigurationInterface_1(UserEmailEventConfiguration.new().jinit_UserEmailEventConfiguration_1(hashMap))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_UserEmailEventConfigurationView_1_UserEmailEventConfigurationInterface(userEmailEventConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_UserEmailEventConfigurationView()
    setUserEmailEventConfigurationInterface_1(userEmailEventConfigurationInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    var userEmailEventConfigurationMapping = UserEmailEventConfigurationMapping.new().jinit_UserEmailEventConfigurationMapping_1(getUserEmailEventConfigurationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = userEmailEventConfigurationMapping.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNameValueNodes_3(document, UserEmailEventConfigurationData.NAME, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func getUserEmailEventConfigurationInterface_0():
    return self.userEmailEventConfigurationInterface

func setUserEmailEventConfigurationInterface_1(userEmailEventConfigurationInterface):
    self.userEmailEventConfigurationInterface = userEmailEventConfigurationInterface

