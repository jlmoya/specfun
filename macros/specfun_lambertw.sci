// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 2009 - Pascal Getreuer
//
// Redistribution and use in source and binary forms, with or without 
// modification, are permitted provided that the following conditions are 
// met:
//
//     * Redistributions of source code must retain the above copyright 
//       notice, this list of conditions and the following disclaimer.
//     * Redistributions in binary form must reproduce the above copyright 
//       notice, this list of conditions and the following disclaimer in 
//       the documentation and/or other materials provided with the distribution
//       
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" 
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE 
// IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE 
// ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT OWNER OR CONTRIBUTORS BE 
// LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR 
// CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF 
// SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS 
// INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN 
// CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) 
// ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE 
// POSSIBILITY OF SUCH DAMAGE.

function w = specfun_lambertw ( b , z )
	// The Lambert W-Function.
	//
        // Calling Sequence
        //   w = specfun_lambertw ( b , z )
        //
        // Parameters
        //   b : a matrix of doubles
        //   z : a matrix of doubles
        //   w : a matrix of doubles
        //
	// Description
	//   W = LAMBERTW(Z) computes the principal value of the Lambert 
	//   W-Function, the solution of Z = W*exp(W).  Z may be a 
	//   complex scalar or array.  For real Z, the result is real on
	//   the principal branch for Z >= -1/e.
	//
	//   W = LAMBERTW(B,Z) specifies which branch of the Lambert 
	//   W-Function to compute.  If Z is an array, B may be either an
	//   integer array of the same size as Z or an integer scalar.
	//   If Z is a scalar, B may be an array of any size.
	//
	//   The algorithm uses series approximations as initializations
	//   and Halley's method as developed in Corless, Gonnet, Hare,
	//   Jeffrey, Knuth, "On the Lambert W Function", Advances in
	//   Computational Mathematics, volume 5, 1996, pp. 329-359.
        //
        // Authors
	// Pascal Getreuer 2005-2006
	// Modified by Didier Clamond, 2005
	// Michael Baudin, DIGITEO, 2010 (Scilab port)
        
        [lhs,rhs]=argn()
	if ( rhs == 1 ) then
		z = b
		b = 0
	end

	// Use asymptotic expansion w = log(z) - log(log(z)) for most z
	tmp = log(z + (z == 0)) + %i*b*6.28318530717958648
	w = tmp - log(tmp + (tmp == 0))

	// For b = 0, use a series expansion when close to the branch point
	k = find(b == 0 & abs(z + 0.3678794411714423216) <= 1.5)
	tmp = sqrt(5.43656365691809047*z + 2) - 1 + %i*b*6.28318530717958648
	w(k) = tmp(k)

	for k = 1:36
		// Converge with Halley's iterations, about 5 iterations satisfies
		// the tolerance for most z
		c1 = exp(w)
		c2 = w.*c1 - z
		w1 = w + (w ~= -1)
		dw = c2./(c1.*w1 - ((w + 2).*c2./(2*w1)))
		w = w - dw

		if ( and(abs(dw) < 0.7e-16*(2+abs(w))) ) then
			break
		end
	end

	// Specially handle z = 0
	w(b <> 0 & z == 0) = -%inf
endfunction

