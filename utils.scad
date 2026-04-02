module main2d(total_x=85, total_y=85, round_dist=3) {    
    module main_edge(x_position, y_position) {
        this_x = total_x/2 - round_dist;
        this_y = total_y/2 - round_dist;
        translate([this_x * x_position, this_y * y_position])
            circle(round_dist);
    }
    
    hull() {
        main_edge(-1, -1);
        main_edge(-1, 1);
        main_edge(1, -1);
        main_edge(1, 1);
    }
}
