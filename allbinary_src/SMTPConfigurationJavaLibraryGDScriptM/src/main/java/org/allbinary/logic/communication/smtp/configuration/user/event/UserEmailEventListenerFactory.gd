# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
class_name UserEmailEventListenerFactory
extends JObject

const jinterfaces_UserEmailEventListenerFactory = " "
const jclassname_UserEmailEventListenerFactory = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventListenerFactory"

func jfields_UserEmailEventListenerFactory():
    return self

func jinit_UserEmailEventListenerFactory_0():
    super.jinit_JObject_0()
    self.jfields_UserEmailEventListenerFactory()
    pass
    return self

static func getInstance_3(abeClientInformation, userEmailEventConfigurationInterface, userInterface):
    var params = J.jnewarray(1, null)
    var classes = J.jnewarray(1, null)
    classes[0] = J.jclassof("UserInterface")
    params[0] = userInterface
    return AbeFactory.getInstance_0().getInstance_4(abeClientInformation, userEmailEventConfigurationInterface.getEventListenerClassPath_0(), classes, params)

