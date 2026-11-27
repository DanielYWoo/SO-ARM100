$fn=360;
//include <BOSL2/std.scad>

difference() {
    translate([-9.5,-38,-30]) color("green")cube([19,60,45]);
    import("../STL/SO101/Individual/Base_SO101.stl");
    translate([-9.5,-27,-16]) color("red")cube([19,35,45]);
    translate([0,-10,5])rotate([90,0,0])import("Base-Clamp-Bolt.stl");
}



//import("../STL/SO101/Individual/Base_SO101.stl");
