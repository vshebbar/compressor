# jcl converter for edscan

@name = ( "SOURCE.F", "DATA", "PLOT" );
$Prefix = "";
$Suffix = "";

for ($i = 0; $i < 3; ++$i) {
	while ($line = <>) {
		if ($i == 0 && substr($line, 0, 6) eq "Prefix") {
			$Prefix = substr($line,6);
			chomp $Prefix;
			$Prefix =~ s/^ *//;
			$Prefix =~ s/ *$/ /;
		} elsif ($i == 0 && substr($line, 0, 6) eq "Suffix") {
			$Suffix = substr($line,6);
			chomp $Suffix;
			$Suffix =~ s/^ */ /;
			$Suffix =~ s/ *$//;
		} else {
			last if substr($line,0,1) ne "/";
		}
	}
	if ($line) {
		$file = $name[$i];
		open OFP, ">$file" or die "Can't open $file file\n";
		$page = 0;
		$linect = 9999;
		do {
			if (++$linect > 60) {
				printf "1Input for file %-56s Page %3d\n", $file, ++$page;
				print " --------------------------------------------------------------------------------\n";
				$linect = 2;
			}
			print " $line";
			if (($Prefix || $Suffix) && $i == 2 &&
					substr($line,0,2) ne "L " && $line !~ /^[0-9][0-9]/) {
				chomp $line;
				print OFP "$Prefix$line$Suffix\n";
			} elsif ($i != 1 || ($cp = index($line, "...")) < 0) {
				print OFP $line;
			} elsif (($value = index($line, "=")) < 0) {
				print OFP $line;
			} else {
				$name = substr($line, 0, $value);
				if ($name !~ /\(/) {
					print OFP $line;
				} else {
					$value = substr($line, $value + 1);
					$value =~ s/^ *//;
					$name =~ s/ *$//;
					$n0 = $name;
					$name =~ s/\(.*//;
					$n0 =~ s/$name\(//;
					$n1 = $n0;
					$n0 =~ s/\.\.\..*//;
					$n1 =~ s/$n0//;
					$n1 =~ s/^\.\.\.//;
					$n1 =~ s/\)$//;
					while ($n0 <= $n1) {
						print OFP "$name($n0) = $value";
						++$n0;
					}

				}
			}
		} while (($line = <>) && substr($line,0,1) ne "/");
		close OFP;
	} else {
		print STDERR "Missing input for $file file\n";
		exit 1 if $i < 2;
	}
}
