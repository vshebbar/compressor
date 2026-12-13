# 1 "setsig.F"
      subroutine setsig
      external handler 
	  integer signal

      i1 = signal(SIGFPE, handler, -1)
      i2 = signal(SIGBUS, handler, -1)
      i3 = signal(SIGSEGV, handler, -1)
      if (i1 .lt. 0 .or. i2 .lt. 0 .or. i3 .lt. 0) then
         write (0, *) 'Can''t install signal handlers'
*        stop 1
      end if
      return
      end

      subroutine handler(sig)
      integer sig

      if (sig .eq. SIGFPE) then
         write (0, *) 'Floating point exception'
         return
      else if (sig .eq. SIGBUS) then
         write (0, *) 'Bus error'
      else if (sig .eq. SIGSEGV) then
         write (0, *) 'Segmentation violation'
      end if
      stop 1
      end
