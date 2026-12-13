# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user
class_name UserEmailConfigurationView
extends JObject

const jinterfaces_UserEmailConfigurationView = " DomNodeInterface "
const jclassname_UserEmailConfigurationView = "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationView"
var logUtil = null
var commonStrings = null
var userEmailConfigurationInterface = null

func jfields_UserEmailConfigurationView():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_UserEmailConfigurationView_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_UserEmailConfigurationView()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userEmailConfigurationInterface = UserEmailConfiguration.new().jinit_UserEmailConfiguration_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var childNodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var userEmailEventsConfigurationNode = DomSearchHelper.getNodeNoThrow_2(UserEmailEventsConfigurationData.NAME, childNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var userEmailEventsConfigurationView = UserEmailEventsConfigurationView.new().jinit_UserEmailEventsConfigurationView_1(userEmailEventsConfigurationNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userEmailConfigurationInterface.setUserEmailEventsConfigurationInterface_1(userEmailEventsConfigurationView.getUserEmailEventsConfigurationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_UserEmailConfigurationView_1_UserEmailConfigurationInterface(userEmailConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_UserEmailConfigurationView()
    self.userEmailConfigurationInterface = userEmailConfigurationInterface
    return self

func getEmailConfigurationInterface_0():
    return self.userEmailConfigurationInterface

func toXmlNode_1(document):
    var emailConfigurationMapping = UserEmailConfigurationMapping.new().jinit_UserEmailConfigurationMapping_1(self.userEmailConfigurationInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = emailConfigurationMapping.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNameValueNodes_3(document, UserEmailConfigurationData.NAME, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var userEmailConfigurationInterface = getEmailConfigurationInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var userEmailEventsConfigurationInterface = userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var userEmailEventsConfigurationView = UserEmailEventsConfigurationView.new().jinit_UserEmailEventsConfigurationView_1(userEmailEventsConfigurationInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(userEmailEventsConfigurationView.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

