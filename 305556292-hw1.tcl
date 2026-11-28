# EX_1 Chaya Orbach 305556292

#----------------
#part 1
#---------------

set ID 305556292
#set num [expr {int(rand() * $ID)}] 

set min_run_num 10
set max_run_num 20
set N [expr {int(rand() * (($max_run_num - $min_run_num + 1)) + $min_run_num)}]

set min_var_num 5
set max_var_num 30

set fp1 [open "${ID}.part1" "w"]

for { set i 1 } { $i <= $N } { incr i } {
        puts $fp1 "Run Number: $i";puts "-------------" ; 
        set M [expr {int(rand() * (($max_var_num - $min_var_num + 1)) + $min_var_num)}]
        puts $fp1 "M = $M";
        set sum_index 0
        for { set j 1 } { $j <= $M} {  incr j } {
            set num [expr {int(rand() * $ID)}] ; 
            puts $fp1 $num; 
            set sum_index [expr {$sum_index+ $num}];
            #puts "sum_index: $sum_index"
        }
        set avg [expr {double($sum_index / $M)}]
        puts $fp1 "Average = $avg"
        puts $fp1 ""
    }

close $fp1
#expr is used because otherwise it wont be used as a calculation, it will be a string


#---------------
# Part 2
#---------------

proc finalize_run {cur_run cur_nums runs_var} {
    upvar 1 $runs_var runs

    if {$cur_run ne "" && [llength $cur_nums] > 0} {
        set max_val [lindex [lsort -real -decreasing $cur_nums] 0]
        set sum_val [expr [join $cur_nums "+"]]
        set avg_val [expr {double($sum_val) / [llength $cur_nums]}]
        lappend runs [list $avg_val $cur_run $max_val]
    }
}

set in_file "${ID}.part1"
set out_file "${ID}.part2"

set fp_in [open $in_file "r"]

set runs {}
set cur_run ""
set cur_nums {}

while {[gets $fp_in line] >= 0} {
    set trimmed [string trim $line]

    if {[regexp {^Run Number:\s*(\d+)$} $trimmed -> rnum]} {
        #^the reg exp start exactly like the following request ,\s* - 0 or more spaces, d collect number 0-9 + makes it 10 and above
        finalize_run $cur_run $cur_nums runs
        set cur_run $rnum
        set cur_nums {}
    } elseif {[string is integer -strict $trimmed]} {
        lappend cur_nums $trimmed
        #it turns runs to list of lists
    }
}

finalize_run $cur_run $cur_nums runs
close $fp_in

# Sort runs by average
set sorted_runs [lsort -real -index 0 $runs]

set fp2 [open $out_file "w"]
puts $fp2 [format "%-13s %-13s %s" "Run Number" "Average" "Maximum"]
puts $fp2 [format "%-13s %-13s %s" "------------" "-------" "-------"]

foreach entry $sorted_runs {
    lassign $entry avg_val rnum max_val
    #lassign- list assign
    puts $fp2 [format "%-13s %-13.1f %s" $rnum $avg_val $max_val]
}

close $fp2

