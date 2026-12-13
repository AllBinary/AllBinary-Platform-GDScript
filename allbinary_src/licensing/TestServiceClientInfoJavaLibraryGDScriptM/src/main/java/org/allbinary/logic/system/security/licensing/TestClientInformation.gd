# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name TestClientInformation
extends AbeClientInformation

const jinterfaces_TestClientInformation = " "
const jclassname_TestClientInformation = "org.allbinary.logic.system.security.licensing.TestClientInformation"

func jfields_TestClientInformation():
    return self

func jinit_TestClientInformation_0():
    super.jinit_AbeClientInformation_4("Test App Name", "0.0.1", "Test App Name 0.0.1", "TA")
    self.jfields_TestClientInformation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

