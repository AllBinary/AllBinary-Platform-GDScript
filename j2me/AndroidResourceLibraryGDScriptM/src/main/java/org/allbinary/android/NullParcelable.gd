# Generated Code Do Not Modify
# package org.allbinary.android
class_name NullParcelable
extends JObject

const jinterfaces_NullParcelable = " Parcelable "
const jclassname_NullParcelable = "org.allbinary.android.NullParcelable"
static var NULL_PARCELABLE = null
static func jget_NULL_PARCELABLE():
    jclinit_NullParcelable()
    return NULL_PARCELABLE
static func jset_NULL_PARCELABLE(value):
    jclinit_NullParcelable()
    NULL_PARCELABLE = value
    return value

static var jclinitstate_NullParcelable = false
static func jclinit_NullParcelable():
    if jclinitstate_NullParcelable:
        return
    jclinitstate_NullParcelable = true
    NULL_PARCELABLE = NullParcelable.new().jinit_NullParcelable_0()

func jfields_NullParcelable():
    return self

func jinit_NullParcelable_0():
    jclinit_NullParcelable()
    super.jinit_JObject_0()
    self.jfields_NullParcelable()
    return self

func describeContents_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

func writeToParcel_2(dest, flags):
    pass

