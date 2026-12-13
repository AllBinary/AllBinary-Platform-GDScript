# Generated Code Do Not Modify
# package org.apache.xmlrpc
class_name XmlRpcException
extends Exception

const jinterfaces_XmlRpcException = " "
const jclassname_XmlRpcException = "org.apache.xmlrpc.XmlRpcException"

func jfields_XmlRpcException():
    return self

func jinit_XmlRpcException_2(code, message):
    super.jinit_Exception_1(message)
    self.jfields_XmlRpcException()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

