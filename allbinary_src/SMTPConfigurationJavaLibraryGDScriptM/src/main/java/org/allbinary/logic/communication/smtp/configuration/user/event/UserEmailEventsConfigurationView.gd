# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
class_name UserEmailEventsConfigurationView
extends JObject

const jinterfaces_UserEmailEventsConfigurationView = " DomNodeInterface "
const jclassname_UserEmailEventsConfigurationView = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView"
var logUtil = null
var commonStrings = null
var userEmailEventsConfigurationInterface = null

func jfields_UserEmailEventsConfigurationView():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_UserEmailEventsConfigurationView_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_UserEmailEventsConfigurationView()
    self.userEmailEventsConfigurationInterface = UserEmailEventsConfiguration.new().jinit_UserEmailEventsConfiguration_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var childNodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var emailEventConfigurationNodeVector = DomSearchHelper.getAllNodesNoThrow_2(UserEmailEventConfigurationData.NAME, childNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = emailEventConfigurationNodeVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            var userEmailConfigurationNode = emailEventConfigurationNodeVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var userEmailEventConfigurationView = UserEmailEventConfigurationView.new().jinit_UserEmailEventConfigurationView_1(userEmailConfigurationNode)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.userEmailEventsConfigurationInterface.addUserEmailEventConfiguration_1(userEmailEventConfigurationView.getUserEmailEventConfigurationInterface_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_UserEmailEventsConfigurationView_1_UserEmailEventsConfigurationInterface(userEmailEventsConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_UserEmailEventsConfigurationView()
    self.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface
    return self

func getUserEmailEventsConfigurationInterface_0():
    return self.userEmailEventsConfigurationInterface

func toXmlNode_1(document):
    var userEmailConfigurationMapping = UserEmailEventsConfigurationMapping.new().jinit_UserEmailEventsConfigurationMapping_1(self.userEmailEventsConfigurationInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = document.createElement_1(UserEmailEventsConfigurationData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var emailEventHashMap = getUserEmailEventsConfigurationInterface_0().getEventConfigurationHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var set = emailEventHashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3((J.jstrs("Number Of Email Events Specified in file: ") + J.jstr(set.size_0())), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var eventNameArray = set.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(eventNameArray)
    if true:
        var index = 0
        while (index < size):
            var eventName = eventNameArray[index]
            var userEmailEventsConfigurationInterface = emailEventHashMap.get_1(eventName)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var userEmailEventConfigurationView = UserEmailEventConfigurationView.new().jinit_UserEmailEventConfigurationView_1(userEmailEventsConfigurationInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(userEmailEventConfigurationView.toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

