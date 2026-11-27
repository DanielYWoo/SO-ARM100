$fn=360;
include <BOSL2/std.scad>
w=48.5;
h=28.7;


difference() {
    union() {
        translate([0,10,2])cuboid([60,42,4], rounding=4, edges = "Z");
        difference() {
            import("../STL/SO101/Individual/Seeedstudio_Mounting_Plate_SO101.stl");
            translate([0,0,2])cuboid([60,42,4], rounding=4, edges = "Z");
        }
    }


    translate([-24.3,-4.4,-1]) {
        cylinder(r=1.5, h=10);
        translate([w, 0, 0]) cylinder(r=1.5, h=10);
        translate([w, h, 0]) cylinder(r=1.5, h=10);
        translate([0, h, 0]) cylinder(r=1.5, h=10);
    }
    translate([-24.3,-4.4,4-2.5]) {
        cylinder(h = 2.5,d = 5.8 / cos(30),$fn = 6);
        translate([w, 0, 0]) cylinder(h = 2.5,d = 5.8 / cos(30),$fn = 6);
        translate([w, h, 0]) cylinder(h = 2.5,d = 5.8 / cos(30),$fn = 6);
        translate([0, h, 0]) cylinder(h = 2.5,d = 5.8 / cos(30),$fn = 6);
    }    

}