# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration
class_name UserConfigurationView
extends JObject

const jinterfaces_UserConfigurationView = " DomNodeInterface "
const jclassname_UserConfigurationView = "org.allbinary.business.user.modules.configuration.UserConfigurationView"
var userConfigurationInterface = null

func jfields_UserConfigurationView():
    return self

func jinit_UserConfigurationView_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_UserConfigurationView()
    self.userConfigurationInterface = UserConfiguration.new().jinit_UserConfiguration_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var childNodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var emailConfigurationNode = DomSearchHelper.getNode_2(UserEmailConfigurationData.NAME, childNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var userEmailConfigurationView = UserEmailConfigurationView.new().jinit_UserEmailConfigurationView_1(emailConfigurationNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var userEmailConfigurationInterface = userEmailConfigurationView.getEmailConfigurationInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userConfigurationInterface.setUserEmailConfigurationInterface_1(userEmailConfigurationInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var timeCreatedNode = DomSearchHelper.getNode_2(EntryData.getInstance_0().TIMECREATED, childNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var timeCreatedView = TimeCreatedView.new().jinit_TimeCreatedView_1(timeCreatedNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userConfigurationInterface.setTimeCreated_1(timeCreatedView.getTimeCreated_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var timeLastModifiedNode = DomSearchHelper.getNode_2(EntryData.getInstance_0().LASTMODIFIED, childNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var timeLastModifiedView = TimeLastModifiedView.new().jinit_TimeLastModifiedView_1(timeLastModifiedNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userConfigurationInterface.setTimeLastModified_1(timeLastModifiedView.getTimeLastModified_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_UserConfigurationView_1_UserConfigurationInterface(userConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_UserConfigurationView()
    self.userConfigurationInterface = userConfigurationInterface
    return self

func getUserConfigurationInterface_0():
    return self.userConfigurationInterface

func toXmlNode_1(document):
    var node = document.createElement_1(UserConfigurationData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var userEmailConfigurationView = UserEmailConfigurationView.new().jinit_UserEmailConfigurationView_1(self.userConfigurationInterface.getUserEmailConfigurationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(userEmailConfigurationView.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var timeCreatedView = TimeCreatedView.new().jinit_TimeCreatedView_1(self.userConfigurationInterface.getTimeCreated_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(timeCreatedView.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var timeLastModifiedView = TimeLastModifiedView.new().jinit_TimeLastModifiedView_1(self.userConfigurationInterface.getTimeLastModified_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(timeLastModifiedView.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

