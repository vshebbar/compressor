# jcl converter for edscan

@name = ( "SOURCE.F", "DATA", "PLOT" );
$Prefix = "";
$Suffix = "";
@Notes = ();
$source = \*STDIN;
@sources = ();

for ($section = 0; $section < 3; ++$section) {
	while ($line = &readline) {
		if ($section == 0 && substr($line, 0, 6) eq "Prefix") {
			$Prefix = substr($line,6);
			chomp $Prefix;
			$Prefix =~ s/^ *//;
			$Prefix =~ s/ *$/ /;
		} elsif ($section == 0 && substr($line, 0, 6) eq "Suffix") {
			$Suffix = substr($line,6);
			chomp $Suffix;
			$Suffix =~ s/^ */ /;
			$Suffix =~ s/^ // if $Suffix =~ /^ [,;:]/;
			$Suffix =~ s/ *$//;
		} elsif ($section == 0 && substr($line, 0, 4) eq "Note") {
			chomp $line;
			@Words = split(' ', substr($line,4));
			foreach $word (@Words) {
				$n = scalar @Notes;
				if ($n == 0) {
					$Notes[$n] = $word;
				} else {
					--$n;
					$l = length($Notes[$n]);
					if ($l == 0) {
						$Notes[$n] = $word;
					} else {
						if (substr($Notes[$n], $l-1) =~ /[.?!]/) {
							$space = "  ";
						} else {
							$space = " ";
						}
						if ($l + length($space) + length($word) <= 80) {
							$Notes[$n] = $Notes[$n] . $space . $word;
						} else {
							++$n;
							$Notes[$n] = $word;
						}
					}
				}
			}
		} else {
			last if substr($line,0,1) ne "/";
		}
	}
	for ($i = 0; $i < scalar @Notes; ++$i) {
		printf "%s\n", $Notes[$i];
	}
	if ($line) {
		$file = $name[$section];
		open OFP, ">$file" or die "Can't open file $section '$file'\n";
		$page = 0;
		$linect = 9999;
		do {
			if (++$linect > 60) {
				printf "1Input for file %-56s Page %3d\n", $file, ++$page;
				print " --------------------------------------------------------------------------------\n";
				$linect = 2;
			}
			print " $line";
			if ($section == 1) {
				$line =~ s/^ */ /;
			}
			if (($Prefix || $Suffix) && $section == 2 &&
					substr($line,0,2) ne "L " && $line !~ /^[0-9][0-9]/) {
				chomp $line;
				print OFP "$Prefix$line$Suffix\n";
			} elsif ($section != 1 || ($value = index($line, "=")) < 0) {
				print OFP $line unless $section == 1 && $line =~ /^ *#/;;
				if ($section == 0 && $line =~ /ELEIIHDA/ && $Notes[0]) {
					for ($i = 0; $i < scalar @Notes; ++$i) {
						$line = sprintf "data NOTES(%d)/'%s'/", $i + 1, $Notes[$i];
						if ($i < 4) {
							printf OFP "      %s\n", substr($line, 0, 66);
							printf OFP "     &%s\n", substr($line, 66) if (length($line) > 66);
						} else {
							printf OFP "*OOPS %s\n", $line;
						}
					}
					@Notes = ();
				}
			} elsif ($line !~ /^ *#/) {
				chomp $line;
				$line =~ s/\.TRUE\./T/;
				$line =~ s/\.FALSE\./F/;
				if (($cp = index($line, "..")) < 0) {
					print OFP "$line,\n";
				} else {
					$name = substr($line, 0, $value);
					if ($name !~ /\(/) {
						print OFP "$line,\n";
					} else {
						$value = substr($line, $value + 1);
						$value =~ s/^ *//;
						$name =~ s/ *$//;
						$n0 = $name;
						$name =~ s/\(.*//;
						$n0 =~ s/$name\(//;
						$n1 = $n0;
						$n0 =~ s/\.\..*//;
						$n1 =~ s/$n0//;
						$n1 =~ s/^\.\.\.//;
						$n1 =~ s/\)$//;
						while ($n0 <= $n1) {
							print OFP "$name($n0) = $value,\n";
							++$n0;
						}

					}
				}
			}
		} while (($line = &readline) && substr($line,0,1) ne "/");
		close OFP;
	} else {
		print STDERR "Missing input for $file file\n";
		exit 1 if $section < 2;
	}
}

sub readline {
	my ($buffer);

	$buffer = <$source>;
	if (substr($buffer, 0, 8) eq '$INSERT ') {
		chomp $buffer;
		$buffer =~ s/^[^"]*"//;
		$buffer =~ s/"$//;
		if (-f $buffer) {
			push @sources, $source;
			$i = @sources;
			$cmd = "\$source = \\*SOURCE$i";
			eval $cmd;
			if (! open $source, "<$buffer") {
				$source = pop @sources;
			}
			return &readline();
		}
	}
	if (! defined $buffer) {
		if (@sources <= 0) {
			return undef;
		}
		close $source;
		$source = pop @sources;
		return &readline();
	}
	return $buffer;
}
