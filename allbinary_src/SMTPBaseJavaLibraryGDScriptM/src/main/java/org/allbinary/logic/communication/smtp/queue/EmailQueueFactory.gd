# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.queue
class_name EmailQueueFactory
extends JObject

const jinterfaces_EmailQueueFactory = " "
const jclassname_EmailQueueFactory = "org.allbinary.logic.communication.smtp.queue.EmailQueueFactory"
static var emailQueueInterface = null
static func jget_emailQueueInterface():
    jclinit_EmailQueueFactory()
    return emailQueueInterface
static func jset_emailQueueInterface(value):
    jclinit_EmailQueueFactory()
    emailQueueInterface = value
    return value

static var jclinitstate_EmailQueueFactory = false
static func jclinit_EmailQueueFactory():
    if jclinitstate_EmailQueueFactory:
        return
    jclinitstate_EmailQueueFactory = true
    emailQueueInterface = BasicEmailQueue.getInstance_0()

func jfields_EmailQueueFactory():
    return self

func jinit_EmailQueueFactory_0():
    jclinit_EmailQueueFactory()
    super.jinit_JObject_0()
    self.jfields_EmailQueueFactory()
    pass
    return self

static func getInstance_0():
    jclinit_EmailQueueFactory()
    return EmailQueueFactory.emailQueueInterface

