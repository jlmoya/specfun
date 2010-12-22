// Copyright (C) 2010 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt


// The function takes a 2 x 3 matrix of doubles.
function y = myfunction ( x )
  specfun_checkflint ( "myfunction" , x , "x" , 1 )
  y = 2 * x
endfunction
// Calling sequences which work
y = myfunction ( ones(2,3) );
y = myfunction ( zeros(2,3) );
// Calling sequences which generate an error
ierr=execstr("y = myfunction ( 1.5 )","errcatch");
assert_checkequal ( ierr , 10000 );


