// Copyright (C) 2009 - Michael Baudin
// Copyright (C) 2009-2010 - DIGITEO - Michael Baudin

function c = specfun_combinerepeat ( varargin )
    //   Returns repeated combinations.
    //
    // Calling Sequence
    //   c = specfun_combinerepeat ( x )
    //   c = specfun_combinerepeat ( x , k )
    //
    // Parameters
    //   x : a m-by-n matrix, the matrix to produce combination from.
    //   k : a 1-by-1 matrix of floating point integers, the number of repeted combinations (default k = 2), must be greater than 1.
    //   c : a (k*m)-by-(n^k) matrix, same type as x
    //
    // Description
    //   Uses a fast algorithm to produce repeated combinations of x with itself. 
    //   <itemizedlist>
    //   <listitem>If k=1, then returns x.</listitem>
    //   <listitem>If k=2, then returns combinations of x and x.</listitem>
    //   <listitem>If k=3, then returns combinations of x and x and x.</listitem>
    //   <listitem>etc...</listitem>
    //   </itemizedlist>
    //
    //   For performance reasons, the combinations are stored column-by-column, that 
    //   is, the combination #k is in c(:,k), with k=1,2,...,n^k.
    //
    //   Can process matrices of doubles, strings, booleans and all integers (signed,unsigned, 
    //   8-bits, 16-bits, 32-bits).
    //
    //   The algorithm makes use of the Kronecker product for good performances. 
    // 
    // Examples
    // // Compute repeated combinations of x:
    // x = [1 2 3];
    // specfun_combinerepeat ( x )
    // specfun_combinerepeat ( x , 1 )
    // specfun_combinerepeat ( x , 2 )
    // specfun_combinerepeat ( x , 3 )
    // specfun_combinerepeat ( x , 4 )
    // // Uses specfun_combinerepeat
    // // Same as k=2
    // specfun_combinerepeat ( x , x ) 
    // // Same as k=3
    // specfun_combinerepeat ( x , x , x )
    // // Same as k=4
    // specfun_combinerepeat ( x , x , x , x )
    //
    // // Repeated combinations of booleans
    // computed = specfun_combinen ( [%t %f] )
    // // Repeated combinations of strings
    // computed = specfun_combinen ( ["A" "C" "T" "G"] )
    // // Repeated combinations of integers
    // computed = specfun_combinen ( uint8(1:3) )
    //
    // Authors
    // Copyright (C) 2009 - Michael Baudin
    // Copyright (C) 2009-2010 - DIGITEO - Michael Baudin
    //

    [lhs,rhs]=argn()
    apifun_checkrhs ( "specfun_combinerepeat" , rhs , 1:2 )
    apifun_checklhs ( "specfun_combinerepeat" , lhs , 0:1 )
    //
    // Get arguments
    x = varargin(1)
    if ( rhs <= 1 ) then
      k = 2
    else
      k = varargin(2)
    end
    //
    // Check Type
    apifun_checktype ( "specfun_combinerepeat" , x , "x" , 1 , ["constant" "string" "boolean" "int8" "uint8"  "int16" "uint16" "int32" "uint32"] )
    apifun_checktype ( "specfun_combinerepeat" , k , "k" , 2 , "constant" )
    //
    // Check size
    apifun_checkscalar ( "myfunction" , k , "k" , 2 )
    //
    // Check content
    apifun_checkgreq ( "myfunction" , k , "k" , 2 , 1 )
    // TODO : use apifun_checkflint when ready
    //
    // Proceed...
    c = x
    if ( k == 1 ) then
      return
    end
    for j = 2 : k
      c = specfun_combine( c , x )
    end
endfunction


