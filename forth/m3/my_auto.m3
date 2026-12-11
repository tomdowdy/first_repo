\ Tests

cr cr ." Loading my_auto.m3. "

: >lower ( a n -- a n, string to lower case )
	2dup for dup @ $20 or over ! 1 + next drop ;

: compare_ \ ( a1 u1 a2 u2 -- f ) case insensitive string compare
	rot dup >r over >r min  \ a1 a2 um |r u1 u2
	BEGIN dup 0>
	WHILE -rot 
		over c@ $20 or over c@ $20 or 2dup <> IF
			2r> 2drop < >r 2drop drop r> IF -1 ELSE 1 THEN EXIT
		THEN 2drop
		1+ swap 1+ swap rot 1-
	REPEAT drop 2drop
	2r> 2dup = IF 2drop 0 EXIT THEN < IF -1 ELSE 1 THEN ;

: search_ \ ( a1 u1 a2 u2 -- a3 u3 f ) case insensitive search string within string
	dup 0= IF 2drop true EXIT THEN
	pluck over u< not
	IF	pluck over - 4 pick tuck +
		DO	2dup i over compare_ 0=
			IF 2drop + i swap over - true UNLOOP EXIT THEN
		-1 +LOOP
	THEN 2drop false ;
  
: wrds bl word count dup 0= if 2drop exit then tmp $move 
	tmp count >lower 2drop  
	0 _wunder ! cr "--- Hilevel ---" type cr _last @
	BEGIN dup @ count over c@ '_' = _wunder @ and
		IF 2drop ELSE
		2dup tmp count search_ -rot 2drop 0=
		if 2drop else type space then THEN 4 - @ dup @ 0=
	UNTIL drop
	cr "--- Primitive ---" type cr ['] _header 8 -
	@ begin dup c@ 2 + + dup count 
	2dup tmp count search_ -rot 2drop 0=
	if 2drop else type space then dup c@ 0= until drop cr ;
	
: .. 2drop ;
: ... drop .. ;
: .... .. .. ;

