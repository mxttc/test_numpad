use <utils.scad>;

$fn = 180;

key_spacing = 19.05;
key_size = 14;

switch_plate();

module switch_plate() {
    // linear_extrude(1.5)
    difference() {
        main2d(total_x=84, total_y=84, round_dist=3);
        keys2d();
        screws2d();
    }
}

module screws2d() {
    translate([-38.5,-38.5])
    circle(d=2.2);
    translate([38.5,38.5])
    circle(d=2.2);
    translate([-38.5,38.5])
    circle(d=2.2);
    translate([38.5,-38.5])
    circle(d=2.2);
}

module keys2d() {
    offset = (key_spacing - key_size)/2;
    for(x=[-2:1]) {
        for(y=[-2:1]) {
            translate([offset, offset])
            translate([x*key_spacing, y*key_spacing])
                square(key_size);
        }
    }
}
    
