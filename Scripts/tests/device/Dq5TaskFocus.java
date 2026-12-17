package com.chimeragaming.pixelnavigator.dq5previewaudit;
import java.lang.reflect.*;
/** Bring the already verified emulator task forward without sending a launch intent. */
public final class Dq5TaskFocus {public static void main(String[] args)throws Exception{if(args.length!=1||!"1274".equals(args[0]))throw new IllegalArgumentException("Only the verified existing DQ5 task");Class<?> type=Class.forName("android.app.ActivityTaskManager");Method get=type.getDeclaredMethod("getService");get.setAccessible(true);Object service=get.invoke(null);Method focus=service.getClass().getMethod("setFocusedTask",int.class);focus.setAccessible(true);focus.invoke(service,1274);System.out.println("Existing emulator task focused. No launch intent or game input.");}}
