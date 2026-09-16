\ Will be loaded automatically while booting Min3rd 

cr cr ." Loading auto.m3"

hex
: reset s" _reset" evaluate s" marker _reset" evaluate ;
: >name 5 cells - ;
: dmp 33 cells dump ;
: ndrop for drop next ;
: clr depth ndrop ;
: h- here cell - ;
: ,@ h- @ ;
: ,p ,@ cell negate allot ;
: $move ( caddr n a1 -- ) rot 1 - -rot swap 1 + move ;

create bfr 8 cells allot	
create tmp 64 cells allot

fload C:\GitHub\first_repo\forth\m3\my_auto.m3

marker _reset

cr cr ." Words 'reset' and ,p created." cr cr
." 64 cell buffer named tmp created." cr cr
." 8 cell buffer named bfr created." cr cr
