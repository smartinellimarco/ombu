declare sub a _
	( _
		byval b as long, _
		byval c as long _
	)

private function d _
	( _
		byval e as long _
	) as long

	dim as long f = g + _
		h

	function = f _
		+ i

end function

#macro j( k )
	scope
		if k then
			l( k )
		end if
	end scope
#endmacro

extern "C"
	declare sub m
end extern

sub n
	if o then
		p()
#ifdef q
		r()
#else
		s()
#endif
	end if
end sub
