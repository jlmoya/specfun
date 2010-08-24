// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function y = specfun_gammainc ( varargin )
  // The incomplete gamma function.
  //
  // Calling Sequence
  //   y = specfun_gammainc ( x , a )
  //   y = specfun_gammainc ( x , a , tail )
  //
  // Parameters
  //   x : a matrix of doubles, the upper limit of integration of the gamma density.
  //   a : a matrix of doubles, the shape parameter of the gamma density.
  //   tail : a 1 x 1 matrix of strings, the tail of the CDF function. Set tail="lower" to get the probability from the CDF gamma distribution function, set tail="upper" to get the complementary probability, that is q = 1-p. The default is tail="lower".
  //   y : a matrix of doubles, the incomplete gamma function.
  //
  // Description
  // Returns the incomplete gamma function.
  //
  // The tail option may be used to overcome the limitation of floating point 
  // arithmetic. We may use this option when the output of the gamminc 
  // function is very close to 1. See below for an example.
  //
  // Examples
  // specfun_gammainc(1,2) // Expected : 0.264241117657115
  // specfun_gammainc(2,3) // Expected : 0.323323583816936
  // specfun_gammainc(2,3,"lower") // Expected : 0.323323583816936
  // // We have specfun_gammainc(x,a,"lower") == 1 - specfun_gammainc(x,a,"upper")
  // specfun_gammainc(2,3,"upper") // Expected : 0.676676416183064
  //
  // // The following example shows how to use the tail argument.
  // // For a=1 and x>40, the result is so close to 1 that the 
  // // result is represented by the floating point number y=1.
  // specfun_gammainc(40,1) // Expected : 1
  // // This is why we may compute the complementary probability with
  // // the tail option.
  // specfun_gammainc(40,1,"upper") // Expected : 4.248354255291594e-018
  //
  // Authors
  // Michael Baudin, DIGITEO, 2010
  //
  // Bibliography
  //   http://bugzilla.scilab.org/show_bug.cgi?id=7647
  //   http://lists.scilab.org/cgi-bin/ezmlm-browse?list=dev&cmd=showmsg&msgnum=1889

  [lhs,rhs]=argn();
  if ( rhs < 2 | rhs > 3 ) then
    errmsg = msprintf(gettext("%s: Unexpected number of input arguments : %d provided while from 2 to 3 are expected."), "specfun_gammainc", rhs)
    error(errmsg)
  end
  //
  x = varargin(1)
  a = varargin(2)
  if ( rhs < 3 ) then
    tail = "lower"
  else
    tail = varargin(3)
  end
  //
  if ( type(x)<>1 ) then
    errmsg = msprintf(gettext("%s: Unexpected type for argument #%d. Expected constant but got %s instead."), "specfun_gammainc", 1 , typeof(x))
    error(errmsg)
  end
  if ( type(a)<>1 ) then
    errmsg = msprintf(gettext("%s: Unexpected type for argument #%d. Expected constant but got %s instead."), "specfun_gammainc", 2 , typeof(a))
    error(errmsg)
  end
  if ( type(tail)<>10 ) then
    errmsg = msprintf(gettext("%s: Unexpected type for argument #%d. Expected string but got %s instead."), "specfun_gammainc", 3 , typeof(tail))
    error(errmsg)
  end
  //
  [p,q] = cdfgam("PQ",x,a,1)
  select tail
  case "lower"
    y = p
  case "upper"
    y = q
  else
    errmsg = msprintf(gettext("%s: Unexpected tail argument: %s. Expected ""lower"" or ""upper""."), "specfun_gammainc", tail);
    error(errmsg)
  end
endfunction



