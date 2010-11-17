// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt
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
//
function flag = assert_equal ( computed , expected )
  if ( and ( computed==expected ) ) then
    flag = 1;
  else
    flag = 0;
  end
  if flag <> 1 then pause,end
endfunction

//
// assert_true --
//   Returns 1 if the condition is true
// Arguments
//   computed : the matrix of booleans
//
function flag = assert_true ( computed )
  if ( and ( computed ) ) then
    flag = 1;
  else
    flag = 0;
  end
  if flag <> 1 then pause,end
endfunction
//
// Values of n for which factorial is exact.
// Exact values from Wolfram Alpha.
expected = [
    0.     1.                          
    1.     1.                          
    2.     2.                          
    3.     6.                          
    4.     24.                         
    5.     120.                        
    6.     720.                        
    7.     5040.                       
    8.     40320.                      
    9.     362880.                     
    10.    3628800.                    
    11.    39916800.                   
    12.    479001600.                  
    13.    6227020800.                 
    14.    87178291200.                
    15.    1307674368000.              
    16.    20922789888000.             
];
computed = specfun_factorial(expected(:,1));
assert_equal ( computed , expected(:,2) );
//
// Values of n for which factorial is approximate.
// Exact values from Wolfram Alpha.
//
expected = [
  17 355687428096000
  18 6402373705728000
  19 121645100408832000
  20 2432902008176640000
  21 51090942171709440000
  22 1124000727777607680000
  23 25852016738884976640000
  24 620448401733239439360000
  25 15511210043330985984000000
  26 403291461126605635584000000
  50 3.04140932017133780436126e64
  100 9.332621544394415268e157
  130 6.466855489220473672e219
  170 7.257415615307998967e306
];
ntests = size(expected,"r");
for k = 1 : ntests
  n = expected(k,1);
  f = expected(k,2);
  computed = specfun_factorial(n);
  if ( %f ) then
    r = ceil(abs(computed-f)/f/%eps);
    mprintf("n=%d, r=%d\n",n,r)
  end
  assert_close ( computed, f, 2^9*%eps );
end
//
assert_equal ( specfun_factorial(171) , %inf );
assert_equal ( specfun_factorial(1.e307) , %inf );
assert_equal ( specfun_factorial(%inf) , %inf );

