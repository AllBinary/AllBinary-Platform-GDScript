# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.button
class_name TouchButtonAndroidResources
extends Init

const jinterfaces_TouchButtonAndroidResources = " "
const jclassname_TouchButtonAndroidResources = "org.allbinary.android.input.motion.button.TouchButtonAndroidResources"

func jfields_TouchButtonAndroidResources():
    return self

func jinit_TouchButtonAndroidResources_0():
    super.jinit_Init_0()
    self.jfields_TouchButtonAndroidResources()
    return self

func init_0():
    var resourceUtil = ResourceUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var androidResources = AndroidResources.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var RESOURCE_STRING_ARRAY = [TouchButtonBlankResource.getInstance_0(), TouchButtonGenericActionResource.getInstance_0(), TouchButtonStartResource.getInstance_0(), TouchButtonUpResource.getInstance_0(), TouchButtonDownResource.getInstance_0(), TouchButtonTurnLeftResource.getInstance_0(), TouchButtonTurnRightResource.getInstance_0(), TouchButtonStrafeLeftResource.getInstance_0(), TouchButtonStrafeRightResource.getInstance_0()]
    if JThrowable.any_pending and JThrowable.pending != null: return
    var RESOURCE_ARRAY = J.jnewarray(J.jlen(RESOURCE_STRING_ARRAY), 0)
    if (CommonButtons.getInstance_0().STANDARD_BUTTON_SIZE == 128):
        RESOURCE_ARRAY[0] = androidResources.raw.touch_button_128_by_128
        RESOURCE_ARRAY[1] = androidResources.raw.touch_button_generic_action_128_by_128
        RESOURCE_ARRAY[2] = androidResources.raw.touch_button_start_128_by_128
        RESOURCE_ARRAY[3] = androidResources.raw.touch_button_up_arrow_128_by_128
        RESOURCE_ARRAY[4] = androidResources.raw.touch_button_down_arrow_128_by_128
        RESOURCE_ARRAY[5] = androidResources.raw.touch_button_turn_left_arrow_128_by_128
        RESOURCE_ARRAY[6] = androidResources.raw.touch_button_turn_right_arrow_128_by_128
        RESOURCE_ARRAY[7] = androidResources.raw.touch_button_strafe_left_arrow_128_by_128
        RESOURCE_ARRAY[8] = androidResources.raw.touch_button_strafe_right_arrow_128_by_128
        if OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0().isOverScan_0():
            resourceUtil.addResource_2(RESOURCE_STRING_ARRAY[2].HINT, Integer.valueOf_1(androidResources.raw.ouya_o))
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        RESOURCE_ARRAY[0] = androidResources.raw.touch_button_64_by_64
        RESOURCE_ARRAY[1] = androidResources.raw.touch_button_generic_action_64_by_64
        RESOURCE_ARRAY[2] = androidResources.raw.touch_button_start_64_by_64
        RESOURCE_ARRAY[3] = androidResources.raw.touch_button_up_arrow_64_by_64
        RESOURCE_ARRAY[4] = androidResources.raw.touch_button_down_arrow_64_by_64
        RESOURCE_ARRAY[5] = androidResources.raw.touch_button_turn_left_arrow_64_by_64
        RESOURCE_ARRAY[6] = androidResources.raw.touch_button_turn_right_arrow_64_by_64
        RESOURCE_ARRAY[7] = androidResources.raw.touch_button_strafe_left_arrow_64_by_64
        RESOURCE_ARRAY[8] = androidResources.raw.touch_button_strafe_right_arrow_64_by_64
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < J.jlen(RESOURCE_ARRAY)):
            resourceUtil.addResource_2(RESOURCE_STRING_ARRAY[index].RESOURCE, Integer.valueOf_1(RESOURCE_ARRAY[index]))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

