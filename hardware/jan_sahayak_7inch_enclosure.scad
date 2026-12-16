// ============================================================================
// Jan Sahayak — Upgraded Portrait 7" Kiosk + 80mm Embedded Thermal Printer CAD
// ============================================================================
// Stepped Portrait Architecture matching upgraded production BOM (zero overlap):
//   Front Fascia Shell : 194.0 x 272.0 x 22.0 mm (portrait tight bezel + wider 80mm chin)
//   Rear Compute/Print : 164.0 x 242.0 x 44.0 mm (stepped rear core, 66mm max depth)
//
// BOM Pockets & Clearances:
//   1. Waveshare 7" HDMI LCD (C)   : 106.96 x 164.90 x 8.0 mm Portrait (85.92 x 154.21 active)
//   2. NVIDIA Jetson Orin Nano 8GB : 103.0  x 90.5   x 35.0 mm (90° Active DP->FPC HDMI, +72mm I/O bay)
//   3. 8MP IMX179 USB Autofocus    : ~38.0  x 38.0   x 14.0 mm (top brow lens ring)
//   4. Flat Cavity Speaker (4Ω 5W) : 24.0   x 56.0   x 14.0 mm (far-left chin + 16kHz mic pinhole)
//   5. 80mm OEM Thermal Printer    : ~120.0 x 60.0   x 58.0 mm (72mm / 576-dot OPD slip print line)
//   6. GP167 Sealed Tactile Button : Ø32mm concave dish over tactile microswitch on lower-right chin
//
// Toggle `part = "front"` / `"pod"` / `"assembly"` for 3D-printable STLs in PETG.
// ============================================================================

part = "assembly"; // "assembly", "front", "pod"
$fn = 64;

front_w = 194.0;
front_h = 272.0;
front_d = 22.0;
front_r = 14.0;
wall = 3.2;

pod_w = 164.0;
pod_h = 242.0;
pod_d = 44.0; // Z = 0..44 (Front Z = 44..66)
pod_r = 12.0;
back_plate_t = 3.6;

// 1. Portrait Waveshare 7" (C): 107.6 x 165.6 x 8.8 mm centered Y=+18
lcd_pcb_w = 107.6;
lcd_pcb_h = 165.6;
lcd_pcb_d = 8.8;
lcd_act_w = 86.4;
lcd_act_h = 154.6;
lcd_center_y = 18.0; // PCB: -64.8 .. +100.8 mm

// 2. IMX179 Autofocus Camera centered above portrait LCD PCB
cam_w = 36.0;
cam_h = 34.0;
cam_d = 14.5;
cam_center_y = 118.5; // +101.5 .. +135.5 mm cleanly above LCD PCB

// 3. Slim Flat 14mm Cavity Speaker (left chin) + isolated mic hole
spk_w = 24.0;
spk_h = 56.0;
spk_d = 14.5;
spk_center_x = -76.0;
spk_center_y = -100.0;

// 4. 80mm Embedded OEM Panel Thermal Printer (114x58mm panel cutout, 120x60x58mm housing)
prt_cut_w = 114.0;
prt_cut_h = 58.0;
prt_d = 58.6;
prt_center_x = -2.0;
prt_center_y = -100.0; // -129 .. -71 mm cleanly below portrait LCD PCB!

// 5. GP167 Sealed Tactile Dome Button (right chin)
ptt_center_x = 76.0;
ptt_center_y = -100.0;
dish_dia = 31.0;

module rounded_slab(w, h, d, r) {
  linear_extrude(height = d)
    offset(r = r)
      square([w - 2*r, h - 2*r], center = true);
}

module front_fascia_shell() {
  difference() {
    translate([0, 0, pod_d])
      rounded_slab(front_w, front_h, front_d, front_r);

    // Join main rear hollow smoothly into stepped rear pod
    translate([0, 0, pod_d - 0.5])
      rounded_slab(pod_w - 2*wall, pod_h - 2*wall, front_d - wall - 4.0, pod_r - wall);

    // Portrait Waveshare 7" (C) Recess + Active Viewing Window
    translate([0, lcd_center_y, pod_d + front_d - wall - lcd_pcb_d])
      cube([lcd_pcb_w, lcd_pcb_h, lcd_pcb_d + 1.0], center = true);
    translate([0, lcd_center_y, pod_d + front_d - wall - 2])
      cube([lcd_act_w, lcd_act_h, wall + 4], center = true);
    // Tight 0.8mm glass trim lip framing portrait LCD cleanly
    translate([0, lcd_center_y, pod_d + front_d - 0.8])
      rounded_slab(110.0, 168.0, 1.2, 6.0);

    // LCD Bottom Port Clearance (90° DP-to-HDMI FPC exit)
    translate([-18.0, -66.0, pod_d + front_d - wall - 14.0])
      cube([48.0, 16.0, 16.0], center = true);

    // IMX179 Autofocus Camera Brow Pocket + Ø14mm Lens Aperture
    translate([0, cam_center_y, pod_d + front_d - wall - cam_d/2])
      cube([cam_w, cam_h, cam_d + 1.0], center = true);
    translate([0, cam_center_y, pod_d + front_d - wall - 2])
      cylinder(h = wall + 5, d = 14.0);

    // Left Flat Cavity Speaker Bay + Hairline Vertical Acoustic Slots + Mic Pinhole
    translate([spk_center_x, spk_center_y, pod_d + front_d - wall - spk_d/2])
      cube([spk_w, spk_h, spk_d + 1.0], center = true);
    for (row = [-20 : 6 : 20]) {
      translate([spk_center_x, spk_center_y + row, pod_d + front_d - wall - 2])
        cube([12.0, 2.0, wall + 5], center = true);
    }
    translate([-89.0, -118.0, pod_d + front_d - wall - 2])
      cylinder(h = wall + 5, d = 2.4);

    // Center 80mm Embedded Thermal Receipt Printer Slot
    translate([prt_center_x, prt_center_y, pod_d + front_d - wall - prt_d/2])
      cube([prt_cut_w, prt_cut_h, prt_d + 2.0], center = true);
    translate([prt_center_x, prt_center_y + 10.0, pod_d + front_d - 2.0])
      cube([prt_cut_w - 6.0, 4.5, 5.0], center = true);

    // Right GP167 Sealed Tactile Pushbutton Aperture
    translate([ptt_center_x, ptt_center_y, pod_d + front_d - wall - 8.0])
      cylinder(h = 18.0, d = 16.0);
    translate([ptt_center_x, ptt_center_y, pod_d + front_d - 1.2])
      cylinder(h = 2.0, d = dish_dia + 2.0);
  }
}

module rear_compute_printer_pod() {
  difference() {
    rounded_slab(pod_w, pod_h, pod_d, pod_r);

    // Open Internal Bay: Upper Jetson (103x90.5x35) + Mid 72mm DP/USB Plenum + Lower 80mm Printer Roll
    translate([0, 0, back_plate_t])
      rounded_slab(pod_w - 2*wall, pod_h - 2*wall, pod_d - back_plate_t + 2.0, pod_r - wall);

    // Circular 25W Blower Fan Intake aligned cleanly to Jetson Fan at Y=+68mm
    for (r = [8 : 7 : 26]) {
      for (a = [0 : 30 : 330]) {
        translate([r*cos(a), 68.0 + r*sin(a), -0.5])
          cylinder(h = back_plate_t + 1.5, d = 3.6);
      }
    }

    // Side Exhaust Louvers along Jetson Heatsink Fins
    for (z_pos = [12 : 6 : pod_d - 6]) {
      for (y_pos = [32 : 8 : 102]) {
        translate([pod_w/2 - wall/2, y_pos, z_pos])
          cube([wall + 4, 3.2, 2.8], center = true);
        translate([-pod_w/2 + wall/2, y_pos, z_pos])
          cube([wall + 4, 3.2, 2.8], center = true);
      }
    }

    // Bottom Service I/O Exit (19V DC Barrel + RJ45 Ethernet + Strain Relief)
    translate([52.0, -pod_h/2 + wall/2, back_plate_t + 10.0])
      cube([34.0, wall + 5, 22.0], center = true);

    // French-Cleat Wall Keyholes
    for (kx = [-48.0, 48.0]) {
      translate([kx, 98.0, -0.5])
        hull() {
          cylinder(h = 2.6, d = 12.0);
          translate([0, 9.0, 0]) cylinder(h = 2.6, d = 6.0);
        }
    }
  }
}

if (part == "front") {
  front_fascia_shell();
} else if (part == "pod") {
  rear_compute_printer_pod();
} else {
  color("#EBE7DF") front_fascia_shell();
  color("#DFDBD2") rear_compute_printer_pod();
}
