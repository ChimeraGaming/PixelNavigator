package com.chimeragaming.pixelnavigator.ui;

/** Original remaining-experience division and 8-bit divisor boundaries. */
public final class CrystalExperienceFixtureTests {
    private static int checks;
    private static void equal(int expected,int current,int next,int experience){
        int actual=CrystalNativeMenus.experiencePixels(current,next,experience);checks++;
        if(expected!=actual)throw new AssertionError(actual+" != "+expected);
    }
    public static void main(String[] args){
        equal(14,236,314,253);
        equal(0,236,314,236);
        equal(64,236,314,314);
        equal(1,236,314,237);
        equal(64,236,314,313);
        equal(0,100,100,100);
        equal(0,100,99,100);
        equal(0,236,314,200);
        equal(64,236,314,400);
        equal(16,0,1000,250);
        equal(0,0,511,1);
        equal(64,0,511,510);
        System.out.println("Passed "+checks+" original Crystal EXP boundary checks");
    }
}
