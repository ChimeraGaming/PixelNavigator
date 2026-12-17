import android.os.Bundle;
import java.lang.reflect.Method;

/** Resume a known existing Android task without delivering a new launch intent. */
public final class ResumeExistingTask {
    public static void main(String[] args)throws Exception {
        if(args.length!=1)throw new IllegalArgumentException("Existing task ID required");
        int task=Integer.parseInt(args[0]);
        Object service=Class.forName("android.app.ActivityTaskManager").getMethod("getService").invoke(null);
        Method move=Class.forName("android.app.IActivityTaskManager").getMethod("moveTaskToFront",
            Class.forName("android.app.IApplicationThread"),String.class,int.class,int.class,Bundle.class);
        move.invoke(service,null,"com.android.shell",task,0,null);
        System.out.println("Resumed existing task "+task);
        System.exit(0);
    }
}
