<#
	.SYNOPSIS
		funzioni per fare merge tra file template e Hashtable

	.DESCRIPTION
		La funzione merge permette di generare n-file 
		la funzione mergeout permette di generare output (a video) partendo da file template
		la funzione mergecontentout permette di generare output (a video) da string array

	.PARAMETER  Template
		


	.EXAMPLE
		es 1

	.EXAMPLE
		es 2

	.EXAMPLE
		es 3

	.INPUTS
		System.String,System.String,System.Collection.Hashtable,System.String

	.OUTPUTS
		none

	.NOTES
		For more information about advanced functions, call Get-Help with any
		of the topics in the links listed below.

	.LINK

#>
function CombineHash {
param( 
	[hashtable]$h1,
	[hashtable]$h2
)
	[hashtable]$result = $h1.Clone();
	$h2.keys |% { if ($result.ContainsKey($_)) { $result[$_]=$h2[$_];} else {$result.Add($_,$h2[$_])} }

	$result;
}
Export-ModuleMember -Function CombineHash

function mergeall {
	param (
		[string]$fileconfig = $(throw "needed file for hash configuration"),
		[string]$filetemplate = $(throw "needed file as template"),
		[string]$outfileextension = ".bat",
		[string]$outfiledir = "target",
		[string]$outfile = $null
	)

	$cfghash = Invoke-Expression $fileconfig
	if ($outfile -ne $null) { $outfile = [System.IO.Path]::GetFileNameWithoutExtension($filetemplate) }

	Write-Debug "working with $filetemplate to produce $outfile...$outfileextension by config $fileconfig"
	Write-Debug ("keys are " + ([string]::Join(" ", ([string[]]$cfghash.Keys))))

	
	$cfghash.Keys |% { 
		$amb=$_; 
		$ambdescription=$cfghash[$amb]["description"]
		gc $filetemplate |% {
			$l=$_; 
			$cfghash[$amb].Keys |% { 
				$l = $l -replace "{$_}", $cfghash[$amb][$_]
			}; 
			$l; 
			} | Out-File -Encoding ascii $outfiledir\$outfile-$amb$outfileextension 
		Write-Debug "produced for $amb [$ambdescription] file $outfiledir\$outfile-$amb$outfileextension"
	}
	
}
Export-ModuleMember -Function mergeall

function mergeout {
	param (
		[string]$filetemplate = $(throw "needed file as template"),
		[Hashtable]$cfghash = $(throw "needed hash as configuration")
	)

	Write-Debug "working with $filetemplate to produce output by hash"
	Write-Debug ("keys are " + ([string]::Join(" ", ([string[]]$cfghash.Keys))))
	
	gc $filetemplate |% {
		$l=$_; 
		$cfghash.Keys |% { 
			$l = $l -replace "{$_}", $cfghash[$_]
		}; 
		$l; 
	} | Out-String -Stream

	Write-Debug "produced output with $filetemplate"
}
Export-ModuleMember -Function mergeout

function mergecontentout {
	param (
		[string[]]$filecontent = $(throw "needed content as template"),
		[Hashtable]$cfghash = $(throw "needed hash as configuration")
	)

	Write-Debug "working with content to produce output by hash"
	Write-Debug ("keys are " + ([string]::Join(" ", ([string[]]$cfghash.Keys))))
	
	$filecontent |% {
		$l=$_; 
		$cfghash.Keys |% { 
			$l = $l -replace "{$_}", $cfghash[$_]
		}; 
		$l; 
	} | Out-String -Stream

	Write-Debug "produced output from content"
}
Export-ModuleMember -Function mergecontentout

function merge {
	param (
		[string]$fileconfig = $(throw "needed file for hash configuration"),
		[string]$filetemplate = $(throw "needed file as template"),
		[string]$outfileextension = ".bat",
		[string]$outfiledir = "target",
		[string]$outfile = $null,
		[string]$prefixmatch = '{',
		[string]$suffixfixmatch = '}',
		[switch]$verbose,
		[string]$exprprefixmatch = '%',
		[string]$exprsuffixfixmatch = '%'
	)


	$cfghash = Invoke-Expression $fileconfig

	# 2011-09-29 -- ma che vada Powershell, e chi lo usa (io), a cagare...
	# if ($outfile -eq $null) { $outfile = [System.IO.Path]::GetFileNameWithoutExtension($filetemplate) }
	if ([string]::IsNullOrEmpty($outfile)) { 
		$outfile = [System.IO.Path]::GetFileNameWithoutExtension($filetemplate) 
		$outfile = $outfile.Replace('.','_').Replace(' ','_')
	}

	Write-Debug "working with $filetemplate to produce $outfile ...$outfileextension by config $fileconfig"
	Write-Debug ("keys are " + ([string]::Join(" ", ([string[]]$cfghash.Keys))))

	
	$cfghash.Keys |? { -not $cfghash[$_].contains('ignore') } |% { 
		$amb=$_;
		
		# in $mycfghash all keys merged between default and current
		if ($cfghash.Keys -contains 'default') { 
#			$mycfghash = $cfghash['default'].Clone(); 
#			$cfghash[$amb].Keys |% { if ($mycfghash.ContainsKey($_)) { $mycfghash[$_]=$cfghash[$amb][$_]; } else { $mycfghash.Add($_,$cfghash[$amb][$_]); } }
			$mycfghash = CombineHash $cfghash['default'] $cfghash[$amb]
		} else {
			$mycfghash = $cfghash[$amb].Clone(); 
		}

		# foreach key replace value substituting eack key with value - hope no infinite loop
		$mycfghashcopy = $mycfghash.Clone();
		$mycfghashcopy.Keys |% { 
			$k0=$_; 

			if ($verbose) { Write-Debug (" before " + $mycfghash[$k0] ) }
			$mycfghashcopy.Keys |% { 
				$mycfghash[$k0] = $mycfghash[$k0] -replace "$prefixmatch$_$suffixfixmatch",$mycfghash[$_]; 
			} 
			# loop 2 per nested defs
			$mycfghashcopy.Keys |% { 
				$mycfghash[$k0] = $mycfghash[$k0] -replace "$prefixmatch$_$suffixfixmatch",$mycfghash[$_]; 
			} 
			if ($verbose) { Write-Debug (" after " + $mycfghash[$k0] ) }
		}

		# loop per expression evaluation of values in hashtable
		$mycfghashcopy.Keys |% { 
			if ($mycfghash[$_] -match ($exprprefixmatch+"(.*)"+$exprsuffixfixmatch)) {
				$mycfghash[$_] = $mycfghash[$_] -replace ($exprprefixmatch+"(.*)"+$exprsuffixfixmatch), (iex $Matches[1])
			}
		}

		if ($verbose) { 
			$mycfghash.Keys |% { Write-Debug ($_ + " = " + $mycfghash[$_]) }
		}
		
		$ambdescription=$mycfghash["description"]
		$amb_tipoamb = ""
		if ($mycfghash.Contains("tipoamb")) { $amb_tipoamb = $mycfghash["tipoamb"] }
		else { 
			if ($mycfghash.Contains("route.ana.mdsource")) { $amb_tipoamb = $mycfghash["route.ana.mdsource"] }
		}
		$thisfile = ("$outfile-$ambdescription-$amb_tipoamb$outfileextension").Replace(' ','_')

		gc $filetemplate |% {
			$l=$_; 
#			# introdotto giro per default values ...
#			if ($cfghash.Keys -contains 'default') {
#				$cfghash['default'].Keys |% { 
#					$l = $l -replace "$prefixmatch$_$suffixfixmatch", $cfghash['default'][$_]
#				}
#			}
			$mycfghash.Keys |% { 
				$l = $l -replace "$prefixmatch$_$suffixfixmatch", $mycfghash[$_]
			}; 

#			# 2nd loop per double translation !!
#			$cfghash[$amb].Keys |% { 
#				$l = $l -replace "$prefixmatch$_$suffixfixmatch", $cfghash[$amb][$_]
#			}; 
			
			$l; 
			} | Out-File -Encoding ascii $outfiledir\$thisfile 
		Write-Debug "produced for $amb [$ambdescription] file $outfiledir\$thisfile"
	}
	
}
Export-ModuleMember -Function merge

function mergeandout {
	param (
		[string]$filetemplate = $(throw "needed file as template"),
		[Hashtable]$cfghash = $(throw "needed hash as configuration"),
		[Hashtable]$cfgdefault = $null,
		[string]$prefixmatch = '{',
		[string]$suffixfixmatch = '}'
	)

	Write-Debug "working with $filetemplate to produce output by hash"
	Write-Debug ("keys are " + ([string]::Join(" ", ([string[]]$cfghash.Keys))))
	
	gc $filetemplate |% {
		$l=$_; 
		if ($cfgdefault -ne $null) {
			$cfgdefault.Keys |% { 
				$l = $l -replace "$prefixmatch$_$suffixfixmatch", $cfgdefault[$_]
			}
		}

		$cfghash.Keys |% { 
			$l = $l -replace "$prefixmatch$_$suffixfixmatch", $cfghash[$_]
		}; 
		$l; 
	} | Out-String -Stream

	Write-Debug "produced output with $filetemplate"
}
Export-ModuleMember -Function mergeandout

function mergeintoonefile {
	param (
		[string]$fileconfig = $(throw "needed file for hash configuration"),
		[string]$filetemplate = $(throw "needed file as template"),
		[string]$prologuefile = $null,
		[string]$epiloguefile = $null,
		[string]$outfileextension = ".bat",
		[string]$outfile = $null,
		[string]$prefixmatch = '{',
		[string]$suffixfixmatch = '}',
		[string]$exprprefixmatch = '%',
		[string]$exprsuffixfixmatch = '%'
	)

	$cfghash = Invoke-Expression $fileconfig
	if ( [string]::IsNullOrEmpty($outfile) ) { 
		$outfile = [System.IO.Path]::GetFileNameWithoutExtension($filetemplate) 
		if ([System.IO.Path]::GetExtension($filetemplate) -eq $outfileextension) {
			$(throw "same extension for tempalte e result file: correct!!");
			return;
		}
	}
	
	Write-Debug "working with $filetemplate to produce $outfile.$outfileextension by config $fileconfig"
	Write-Debug ("keys are " + ([string]::Join(" ", ([string[]]$cfghash.Keys))))

	Write-Debug "p- $prologuefile -p"
	if ( -not [string]::IsNullOrEmpty($prologuefile) ) {
		gc $prologuefile | Out-File -Encoding ascii $outfile$outfileextension  
		Write-Debug "inserted file $prologuefile into $outfile$outfileextension"
	}

	if ($cfghash.Keys -contains 'default') {
		$currhash = CombineHash $cfghash['default'] $cfghash[$amb]
	} else {
		$currhash = $cfghash[$amb];
	}
	$currhash.Keys |% { 
		Write-Debug ("using $_  --> " + $currhash[$_] + "");
	}; 
	
	$cfghash.Keys |? { $_ -ne 'default' } |% { 
		$amb=$_; 
		$ambdescription=$cfghash[$amb]["description"]
		gc $filetemplate |% {
			$l=$_; 
#			# introdotto giro per default values ...
#			if ($cfghash.Keys -contains 'default') {
#				$cfghash['default'].Keys |% { 
#					$l = $l -replace "$prefixmatch$_$suffixfixmatch", $cfghash['default'][$_]
#				}
#			}

			$currhash[$amb].Keys |% { 
				$l = $l -replace "$prefixmatch$_$suffixfixmatch", $currhash[$amb][$_]
			}; 
			
			# two tastes is better than one ... [2013-03-19] ...
			$currhash[$amb].Keys |% { 
				$l = $l -replace "$prefixmatch$_$suffixfixmatch", $currhash[$amb][$_]
			}; 

			# to evaluate possible expression with function ...[2013-09-03] ...
			if ($l -match ($exprprefixmatch+"(.*)"+$exprsuffixfixmatch)) {
				$l = $l -replace ($exprprefixmatch+"(.*)"+$exprsuffixfixmatch), (iex $Matches[1])
			}

			$l; 
Write-Debug "going to output $l [for $amb]"
			} | Out-File -Append -Encoding ascii $outfile$outfileextension 
		Write-Debug "produced output for $amb [$ambdescription] "
	}
	
	if ( -not [string]::IsNullOrEmpty($epiloguefile) ) {
		gc $epiloguefile | Out-File -Append -Encoding ascii $outfile$outfileextension
		Write-Debug "appended file $epiloguefile to $outfile$outfileextension"
	}
	Write-Debug "produced file $outfile$outfileextension"
	
}
Export-ModuleMember -Function mergeintoonefile


function mergeintoonefileordered {
	param (
		[string]$fileconfig = $(throw "needed file for hash configuration"),
		[string]$filetemplate = $(throw "needed file as template"),
		[string]$prologuefile = $null,
		[string]$epiloguefile = $null,
		[string]$outfileextension = ".bat",
		[string]$outfile = $null,
		[string]$prefixmatch = '{',
		[string]$suffixfixmatch = '}',
		[string]$exprprefixmatch = '%',
		[string]$exprsuffixfixmatch = '%'
	)

	Write-Debug "going to invoke expr $fileconfig"

	$cfghash = Invoke-Expression $fileconfig
	if ( [string]::IsNullOrEmpty($outfile) ) { 
		$outfile = [System.IO.Path]::GetFileNameWithoutExtension($filetemplate) 
		if ([System.IO.Path]::GetExtension($filetemplate) -eq $outfileextension) {
			$(throw "same extension for tempalte e result file: correct!!");
			return;
		}
	}
	
	Write-Debug "working with $filetemplate to produce $outfile.$outfileextension by config $fileconfig"
	Write-Debug ("keys count " + ($cfghash.Keys.Count))
	Write-Debug ("keys are " + ([string]::Join(" ", ([string[]]$cfghash.Keys))))

	Write-Debug "p- $prologuefile -p"
	if ( -not [string]::IsNullOrEmpty($prologuefile) ) {
		gc $prologuefile | Out-File -Encoding ascii $outfile$outfileextension  
		Write-Debug "inserted file $prologuefile into $outfile$outfileextension"
	}
	
	$cfghash.Keys | sort -property @{Expression={$cfghash[$_]['codprov']};}  |? { $_ -ne 'default' } |% { 
		$amb=$_; 
		$ambdescription=$cfghash[$amb]["description"]

		if ($cfghash.Keys -contains 'default') {
			$currhash = CombineHash $cfghash['default'] $cfghash[$amb]
		} else {
			$currhash = $cfghash[$amb];
		}
		$currhash.Keys |% { 
			Write-Debug ("using $_  --> " + $currhash[$_] + "");
		}; 

		gc $filetemplate |% {
			$l=$_; 
			# introdotto giro per default values ...
#			if ($cfghash.Keys -contains 'default') {
#				$cfghash['default'].Keys |% { 
#					$l = $l -replace "$prefixmatch$_$suffixfixmatch", $cfghash['default'][$_]
#				}
#			}
#			$cfghash[$amb].Keys |% { 
#				$l = $l -replace "$prefixmatch$_$suffixfixmatch", $cfghash[$amb][$_]
#			}; 
#
#			
#			# two tastes is better than one ... [2013-03-19] ...
#			$cfghash[$amb].Keys |% { 
#				$l = $l -replace "$prefixmatch$_$suffixfixmatch", $cfghash[$amb][$_]
#			}; 

			$currhash.Keys |% { 
				$l = $l -replace "$prefixmatch$_$suffixfixmatch", $currhash[$_]
			}; 
#			# two tastes is better than one ... [2013-03-19] ...
			$currhash.Keys |% { 
				$l = $l -replace "$prefixmatch$_$suffixfixmatch", $currhash[$_]
			}; 

			# to evaluate possible expression with function ...[2013-09-03] ...
			if ($l -match ($exprprefixmatch+"(.*)"+$exprsuffixfixmatch)) {
				$l = $l -replace ($exprprefixmatch+"(.*)"+$exprsuffixfixmatch), (iex $Matches[1])
			}
			
			$l; 
Write-Debug "going to output $l [for $amb]"
			} | Out-File -Append -Encoding ascii $outfile$outfileextension 
		Write-Debug "produced output for $amb [$ambdescription] "
	}
	
	if ( -not [string]::IsNullOrEmpty($epiloguefile) ) {
		gc $epiloguefile | Out-File -Append -Encoding ascii $outfile$outfileextension
		Write-Debug "appended file $epiloguefile to $outfile$outfileextension"
	}
	Write-Debug "produced file $outfile$outfileextension"
	
}
Export-ModuleMember -Function mergeintoonefileordered




function Merge-Tokens2 {
param($template, $tokens, $prefixdelimiter='${',$suffixdelimiter='}', $escapedprefixdelimiter='\$\{',$escapedsuffixdelimiter='\}')

    return [regex]::Replace(
        $template,
#        ($prefixdelimiter + '(?<tokenName>[\w|\.]+)' + $suffixdelimiter),
        ([regex]::Replace($prefixdelimiter,'(.)','\$1') + '(?<tokenName>[\w|\.]+)' + [regex]::Replace($suffixdelimiter,'(.)','\$1')),
        {
            param($match)

            $tokenName = $match.Groups['tokenName'].Value

#            return &{ if ($tokens.ContainsKey($tokenName)) {$tokens[$tokenName]} else { ($prefixdelimiter -replace '\\','') + $tokenName + ($suffixdelimiter -replace '\\','') } }
			$tokenValue = &{ if ($tokens.ContainsKey($tokenName)) {$tokens[$tokenName]} else { ($prefixdelimiter) + $tokenName + ($suffixdelimiter) } }
            Write-Debug "token: $tokenName -> |$tokenValue|";

			return $tokenValue 
		})
}
Export-ModuleMember -Function Merge-Tokens2

function Merge-Tokens2infile {
param($filename, $tokens,$prefixdelimiter='${',$suffixdelimiter='}')

    $lclescapedpref = [regex]::Replace($prefixdelimiter,'(.)','\$1');
    $lclescapedsuff = [regex]::Replace($suffixdelimiter,'(.)','\$1') 
    gc $filename |% { Merge-Tokens2 $_ $tokens $prefixdelimiter $suffixdelimiter $lclescapedpref $lclescapedsuff } | Out-String -Stream

}
Export-ModuleMember -Function Merge-Tokens2infile

function merge2 {
	param (
		[string]$fileconfig = $(throw "needed file for hash configuration"),
		[string]$filetemplate = $(throw "needed file as template"),
		[string]$outfileextension = ".bat",
		[string]$outfiledir = "target",
		[string]$outfile = $null,
		[string]$prefixmatch = '{',
		[string]$suffixfixmatch = '}',
		[switch]$verbose,
		[string]$exprprefixmatch = '%',
		[string]$exprsuffixfixmatch = '%'
	)


	$cfghash = Invoke-Expression $fileconfig

	# 2011-09-29 -- ma che vada Powershell, e chi lo usa (io), a cagare...
	# if ($outfile -eq $null) { $outfile = [System.IO.Path]::GetFileNameWithoutExtension($filetemplate) }
	if ([string]::IsNullOrEmpty($outfile)) { 
		$outfile = [System.IO.Path]::GetFileNameWithoutExtension($filetemplate) 
		$outfile = $outfile.Replace('.','_').Replace(' ','_')
	}

	Write-Debug "working with $filetemplate to produce $outfile ...$outfileextension by config $fileconfig"
	Write-Debug ("keys are " + ([string]::Join(" ", ([string[]]$cfghash.Keys))))

	
	$cfghash.Keys |? { -not $cfghash[$_].contains('ignore') } |% { 
		$amb=$_;
		
		# in $mycfghash all keys merged between default and current
		if ($cfghash.Keys -contains 'default') { 
#			$mycfghash = $cfghash['default'].Clone(); 
#			$cfghash[$amb].Keys |% { if ($mycfghash.ContainsKey($_)) { $mycfghash[$_]=$cfghash[$amb][$_]; } else { $mycfghash.Add($_,$cfghash[$amb][$_]); } }
			$mycfghash = CombineHash $cfghash['default'] $cfghash[$amb]
		} else {
			$mycfghash = $cfghash[$amb].Clone(); 
		}

		# foreach key replace value substituting eack key with value - hope no infinite loop
		$mycfghashcopy = $mycfghash.Clone();
		$mycfghashcopy.Keys |% { 
			$k0=$_; 

			if ($verbose) { Write-Debug (" before " + $mycfghash[$k0] ) }

			$mycfghash[$k0] = Merge-Tokens2 $mycfghash[$k0] $mycfghash $prefixmatch $suffixfixmatch ([regex]::Replace($prefixmatch,'(.)','\$1')) ([regex]::Replace($suffixfixmatch,'(.)','\$1'))

			# loop 2 per nested defs
			$mycfghash[$k0] = Merge-Tokens2 $mycfghash[$k0] $mycfghash $prefixmatch $suffixfixmatch ([regex]::Replace($prefixmatch,'(.)','\$1')) ([regex]::Replace($suffixfixmatch,'(.)','\$1'))

			if ($verbose) { Write-Debug (" after " + $mycfghash[$k0] ) }

			# loop 3 per nested defs!!!
			$mycfghash[$k0] = Merge-Tokens2 $mycfghash[$k0] $mycfghash $prefixmatch $suffixfixmatch ([regex]::Replace($prefixmatch,'(.)','\$1')) ([regex]::Replace($suffixfixmatch,'(.)','\$1'))

			if ($verbose) { Write-Debug (" after after " + $mycfghash[$k0] ) }
		}

		# loop per expression evaluation of values in hashtable
		$mycfghashcopy.Keys |% { 
			if ($mycfghash[$_] -match ($exprprefixmatch+"(.*)"+$exprsuffixfixmatch)) {
				$mycfghash[$_] = $mycfghash[$_] -replace ($exprprefixmatch+"(.*)"+$exprsuffixfixmatch), (iex $Matches[1])
			}
		}

		if ($verbose) { 
			$mycfghash.Keys |% { Write-Debug ($_ + " = " + $mycfghash[$_]) }
		}
		
		$ambdescription=$mycfghash["description"]
		$amb_tipoamb = ""
		if ($mycfghash.Contains("tipoamb")) { $amb_tipoamb = $mycfghash["tipoamb"] }
		else { 
			if ($mycfghash.Contains("route.ana.mdsource")) { $amb_tipoamb = $mycfghash["route.ana.mdsource"] }
		}
		$thisfile = ("$outfile-$ambdescription-$amb_tipoamb$outfileextension").Replace(' ','_')

        Merge-Tokens2infile -filename $filetemplate -tokens $mycfghash -prefixdelimiter '{' | Out-File -Encoding ascii $outfiledir\$thisfile 

		Write-Debug "produced for $amb [$ambdescription] file $outfiledir\$thisfile"
	}
	
}
Export-ModuleMember -Function merge2


function mergehash {
	param (
		[string]$fileconfig = $(throw "needed file for hash configuration"),
		[string]$prefixmatch = '{',
		[string]$suffixfixmatch = '}',
		[switch]$verbose,
		[string]$exprprefixmatch = '%',
		[string]$exprsuffixfixmatch = '%'
	)


	$cfghash = Invoke-Expression $fileconfig
	Write-Debug ("keys are " + ([string]::Join(" ", ([string[]]$cfghash.Keys))))
	

	$newcfghash = @{};

	$cfghash.Keys |? { -not $cfghash[$_].contains('ignore') } |% { 
		$amb=$_;
		
		# in $mycfghash all keys merged between default and current
		if ($cfghash.Keys -contains 'default') { 
#			$mycfghash = $cfghash['default'].Clone(); 
#			$cfghash[$amb].Keys |% { if ($mycfghash.ContainsKey($_)) { $mycfghash[$_]=$cfghash[$amb][$_]; } else { $mycfghash.Add($_,$cfghash[$amb][$_]); } }
			$mycfghash = CombineHash $cfghash['default'] $cfghash[$amb]
		} else {
			$mycfghash = $cfghash[$amb].Clone(); 
		}

		# foreach key replace value substituting eack key with value - hope no infinite loop
		$mycfghashcopy = $mycfghash.Clone();
		$mycfghashcopy.Keys |% { 
			$k0=$_; 

			if ($verbose) { Write-Debug (" before " + $mycfghash[$k0] ) }
			$mycfghashcopy.Keys |% { 
				$mycfghash[$k0] = $mycfghash[$k0] -replace "$prefixmatch$_$suffixfixmatch",$mycfghash[$_]; 
			} 
			# loop 2 per nested defs
			$mycfghashcopy.Keys |% { 
				$mycfghash[$k0] = $mycfghash[$k0] -replace "$prefixmatch$_$suffixfixmatch",$mycfghash[$_]; 
			} 
			if ($verbose) { Write-Debug (" after " + $mycfghash[$k0] ) }
		}

		# loop per expression evaluation of values in hashtable
		$mycfghashcopy.Keys |% { 
			if ($mycfghash[$_] -match ($exprprefixmatch+"(.*)"+$exprsuffixfixmatch)) {
				$mycfghash[$_] = $mycfghash[$_] -replace ($exprprefixmatch+"(.*)"+$exprsuffixfixmatch), (iex $Matches[1])
			}
		}

		if ($verbose) { 
			$mycfghash.Keys |% { Write-Debug ($_ + " = " + $mycfghash[$_]) }
		}
		
		$ambdescription=$mycfghash["description"]
		$amb_tipoamb = ""
		if ($mycfghash.Contains("tipoamb")) { $amb_tipoamb = $mycfghash["tipoamb"] }
		else { 
			if ($mycfghash.Contains("route.ana.mdsource")) { $amb_tipoamb = $mycfghash["route.ana.mdsource"] }
		}

        $newcfghash.Add($amb,$mycfghash)
	}
	
    $newcfghash;
}
Export-ModuleMember -Function mergehash


function mergehash2 {
	param (
		[string]$fileconfig = $(throw "needed file for hash configuration"),
		[string]$prefixmatch = '{',
		[string]$suffixfixmatch = '}',
		[switch]$verbose,
		[string]$exprprefixmatch = '%',
		[string]$exprsuffixfixmatch = '%'
	)


	$cfghash = Invoke-Expression $fileconfig
	Write-Debug ("keys are " + ([string]::Join(" ", ([string[]]$cfghash.Keys))))
	

	$newcfghash = @{};

	$cfghash.Keys |? { -not $cfghash[$_].contains('ignore') } |% { 
		$amb=$_;
		
		# in $mycfghash all keys merged between default and current
		if ($cfghash.Keys -contains 'default') { 
#			$mycfghash = $cfghash['default'].Clone(); 
#			$cfghash[$amb].Keys |% { if ($mycfghash.ContainsKey($_)) { $mycfghash[$_]=$cfghash[$amb][$_]; } else { $mycfghash.Add($_,$cfghash[$amb][$_]); } }
			$mycfghash = CombineHash $cfghash['default'] $cfghash[$amb]
		} else {
			$mycfghash = $cfghash[$amb].Clone(); 
		}

		# foreach key replace value substituting eack key with value - hope no infinite loop
		$mycfghashcopy = $mycfghash.Clone();
		$mycfghashcopy.Keys |% { 
			$k0=$_; 

			if ($verbose) { Write-Debug (" before " + $mycfghash[$k0] ) }

			$mycfghash[$k0] = Merge-Tokens2 $mycfghash[$k0] $mycfghash $prefixmatch $suffixfixmatch ([regex]::Replace($prefixmatch,'(.)','\$1')) ([regex]::Replace($suffixfixmatch,'(.)','\$1'))

			# loop 2 per nested defs
			$mycfghash[$k0] = Merge-Tokens2 $mycfghash[$k0] $mycfghash $prefixmatch $suffixfixmatch ([regex]::Replace($prefixmatch,'(.)','\$1')) ([regex]::Replace($suffixfixmatch,'(.)','\$1'))

			if ($verbose) { Write-Debug (" after " + $mycfghash[$k0] ) }
		}

		# loop per expression evaluation of values in hashtable
		$mycfghashcopy.Keys |% { 
			if ($mycfghash[$_] -match ($exprprefixmatch+"(.*)"+$exprsuffixfixmatch)) {
				$mycfghash[$_] = $mycfghash[$_] -replace ($exprprefixmatch+"(.*)"+$exprsuffixfixmatch), (iex $Matches[1])
			}
		}

		if ($verbose) { 
			$mycfghash.Keys |% { Write-Debug ($_ + " = " + $mycfghash[$_]) }
		}
		
		$ambdescription=$mycfghash["description"]
		$amb_tipoamb = ""
		if ($mycfghash.Contains("tipoamb")) { $amb_tipoamb = $mycfghash["tipoamb"] }
		else { 
			if ($mycfghash.Contains("route.ana.mdsource")) { $amb_tipoamb = $mycfghash["route.ana.mdsource"] }
		}

        $newcfghash.Add($amb,$mycfghash)
	}
	
    $newcfghash;
}
Export-ModuleMember -Function mergehash2
