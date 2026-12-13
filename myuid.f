      integer function myuid(x)
* substitute for getuid with enhancements
* 1) name is implicitly integer
* 2) allows me to see how EDSCAN performs for any user
      integer getuid, runas
      character*8 fakeuid
      myuid = getuid()
      if (myuid .eq. 5581 .or. myuid .eq. 5281) then
         call getenv('FAKE_UID', fakeuid)
         read (fakeuid,*,err=1) runas
         myuid = runas
      end if
1     return
      end
rn
      end
