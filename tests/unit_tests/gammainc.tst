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

y = specfun_gammainc(1,2);
assert_close ( y , 0.264241117657115 , 1.e1 * %eps );
//
y = specfun_gammainc(2,3) 
assert_close ( y , 0.323323583816936 , 1.e1 * %eps );
//
y = specfun_gammainc(2,3,"lower");
assert_close ( y , 0.323323583816936 , 1.e1 * %eps );
//
// We have y = specfun_gammainc(x,a,"lower") == 1 - y = specfun_gammainc(x,a,"upper")
y = specfun_gammainc(2,3,"upper");
assert_close ( y , 0.676676416183064 , 1.e1 * %eps );
//

// The following example shows how to use the tail argument.
// For a=1 and x>40, the result is so close to 1 that the
// result is represented by the floating point number y=1.
y = specfun_gammainc(40,1);
assert_close ( y , 1 , %eps );
//
// This is why we may compute the complementary probability with
// the tail option.
y = specfun_gammainc(40,1,"upper");
assert_close ( y , 4.248354255291594e-018 , %eps );
//

