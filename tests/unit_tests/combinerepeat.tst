// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// <-- JVM NOT MANDATORY -->
// <-- ENGLISH IMPOSED -->

//
// assert_close --
//   Returns 1 if the two real matrices computed and expected are close,
//   i.e. if the relative distance between computed and expected is lesser than epsilon.
// Arguments
//   computed, expected : the two matrices to compare
//   epsilon : a small number
//
function flag = assert_close ( computed, expected, epsilon )
 if expected==0.0 then
   shift = norm(computed-expected);
 else
   shift = norm(computed-expected)/norm(expected);
 end
 if shift < epsilon then
   flag = 1;
 else
   flag = 0;
 end
 if flag <> 1 then pause,end
endfunction
//
// assert_equal --
//   Returns 1 if the two real matrices computed and expected are equal.
// Arguments
//   computed, expected : the two matrices to compare
//   epsilon : a small number
//
function flag = assert_equal ( computed , expected )
 if computed==expected then
   flag = 1;
 else
   flag = 0;
 end
 if flag <> 1 then pause,end
endfunction
//
// Test 2 combinations with one row vector
x = [1 2 3];
computed = specfun_combinerepeat ( x );
expected = [
1,1,1,2,2,2,3,3,3;  
1,2,3,1,2,3,1,2,3
];
assert_equal ( computed , expected );
//
// Test 1 combinations with one row vector
x = [1 2 3];
computed = specfun_combinerepeat ( x , 1 );
expected = x;
assert_equal ( computed , expected );
//
// Test 3 combinations with one row vector
x = [1 2 3];
computed = specfun_combinerepeat ( x , 3 );
expected = [
1,1,1,1,1,1,1,1,1,2,2,2,2,2,2,2,2,2,3,3,3,3,3,3,3,3,3;  
1,1,1,2,2,2,3,3,3,1,1,1,2,2,2,3,3,3,1,1,1,2,2,2,3,3,3;   
1,2,3,1,2,3,1,2,3,1,2,3,1,2,3,1,2,3,1,2,3,1,2,3,1,2,3
];
assert_equal ( computed , expected );
//
// Repeated combinations of booleans
computed = specfun_combinerepeat ( [%t %f] );
expected = [%t,%t,%f,%f;%t,%f,%t,%f];
assert_equal ( computed , expected );
//
// Repeated combinations of strings
computed = specfun_combinerepeat ( ["A" "C" "T" "G"] );
expected = [
"A","A","A","A","C","C","C","C","T","T","T","T","G","G","G","G";  
"A","C","T","G","A","C","T","G","A","C","T","G","A","C","T","G"
];
assert_equal ( computed , expected );
//
// Repeated combinations of integers
computed = specfun_combinerepeat ( uint8(1:3) );
expected = uint8([
1,1,1,2,2,2,3,3,3;  
1,2,3,1,2,3,1,2,3
]);
assert_equal ( computed , expected );

