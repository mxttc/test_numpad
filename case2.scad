use <utils.scad>;

$fn = 180;

difference() {
    union() {
        case();
        inner_case();
    }
    
    screwholes();
    cable_cutout();
}


module inner_case() {
    difference() {
        linear_extrude(25)
        main2d(total_x=85, total_y=85, round_dist=3);
        
        translate([0,0,3])
        linear_extrude(25)
        main2d(total_x=75, total_y=75, round_dist=3);
        
        inner_slice();
        //screwholes();
        //cable_cutout();
    }
}

module case() {
    difference() {
        linear_extrude(30)
        main2d(total_x=95, total_y=95, round_dist=3);
        
        translate([0,0,3])
        linear_extrude(30)
        main2d(total_x=85, total_y=85, round_dist=3);
        
        slice();
    }
}

module slice() {
    rotate([0,5,0])
    translate([0,0,20])
    linear_extrude(20)
    square(110, center = true);
}

module inner_slice() {
    rotate([0,5,0])
    translate([0,0,18])
    linear_extrude(15)
    square(100, center = true);
}

module cable_cutout() {
    translate([-30,0,35])
    rotate([0,270,0])
    linear_extrude(20)
    hull(){
        circle(d=5);
        translate([-25,0,0])
        circle(d=5);
    }
}

module screwholes() {
    translate([-38.5,-38.5,5])
    cylinder(d1=1.8, d2=2.3, h=20);
    translate([38.5,-38.5,5])
    cylinder(d1=1.8, d2=2.3, h=20);
    translate([-38.5,38.5,5])
    cylinder(d1=1.8, d2=2.3, h=20);
    translate([38.5,38.5,5])
    cylinder(d1=1.8, d2=2.3, h=20);
}