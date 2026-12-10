set id "208296053"
set header "# EX_1 Hagai Shani $id"

# --- Part 1: Generate random numbers and compute per-run averages ---
expr { srand($id) }

set N [expr { int(rand() * 11) + 10 }] ;# N in 10..20

set part1_file "${id}.part1"
set fh1 [open $part1_file "w"]

puts $fh1 $header
puts $fh1 "Number of runs: N = $N"

for { set r 1 } { $r <= $N } { incr r } {
    set M [expr { int(rand() * 26) + 5 }] ;# M in 5..30
    set sum 0.0
    set vals [list]

    for { set i 0 } { $i < $M } { incr i } {
        set val [expr { int(rand() * ($id + 1)) }] ;# 0..ID
        lappend vals $val
        set sum [expr { $sum + $val }]
    }

    set avg [expr { $sum / $M }]

    puts $fh1 "Run Number: $r"
    puts $fh1 "-------------"
    puts $fh1 "M = $M"
    foreach v $vals {
        puts $fh1 $v
    }
    puts $fh1 "Average = $avg"
    puts $fh1 ""
}

close $fh1

# --- Part 2: Parse .part1, compute max per run, sort by average ascending ---
set fh_in [open $part1_file "r"]
set runs [list]

set cur_run ""
set cur_vals [list]
set cur_avg ""

while { [gets $fh_in line] >= 0 } {
    set trimmed [string trim $line]
    if { $trimmed eq "" } {
        continue
    }
    if { [regexp {^Run Number:\s*(\d+)$} $trimmed -> rnum] } {
        set cur_run $rnum
        set cur_vals [list]
        set cur_avg ""
    } elseif { [string match "-------------" $trimmed] || [regexp {^M\s*=} $trimmed] } {
        continue
    } elseif { [regexp {^Average\s*=\s*(.+)$} $trimmed -> avg_val] } {
        set cur_avg [expr { double([string trim $avg_val]) }]
        set max_val [lindex $cur_vals 0]
        foreach v $cur_vals {
            if { $v > $max_val } {
                set max_val $v
            }
        }
        lappend runs [list $cur_avg $cur_run $avg_val $max_val]
        set cur_run ""
    } elseif { $cur_run ne "" && [regexp {^\d+$} $trimmed] } {
        lappend cur_vals [expr { int($trimmed) }]
    }
}

close $fh_in

set sorted_runs [lsort -real -index 0 $runs]

set part2_file "${id}.part2"
set fh2 [open $part2_file "w"]

puts $fh2 $header
puts $fh2 [format "%-14s%-22s%s" "Run Number" "Average" "Maximum"]
puts $fh2 [format "%-14s%-22s%s" "------------" "-------" "-------"]

foreach entry $sorted_runs {
    set rnum [lindex $entry 1]
    set avg_str [lindex $entry 2]
    set max_val [lindex $entry 3]
    puts $fh2 [format "%-14s%-22s%s" $rnum $avg_str $max_val]
}

close $fh2
