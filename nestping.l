#!/usr/bin/env pil
(setq DB "~/.pil/nestping")
(unless (info DB)
   (rc DB 'ssh T  'https T  'crates T) )
(de last-vers ()
   (let V NIL
      (in '(curl "-s" "https://raw.githubusercontent.com/rust-lang/crates.io-index/master/pi/ju/pijul")
         (until (eof)
            (from "vers\":\"")
            (setq V (read))
            (line) ) )
      V ) )
(de ssh6 ()
   (let
      (Now (bool (call 'bash '-c "ssh-audit -t15 -6P/home/suite/nestping/sshaudit.cfg nest.pijul.com > /dev/null"))
         Was (rc DB 'ssh6) )
      (if2 Was Now
         NIL
         (prog
            (call 'toot 'post "Nest ssh6 down")
            (mail "localhost" 25 "mpech@envs.net" (quote "mpech@envs.net" "pe@pijul.org") "Nest ssh6 down") )
         (prog
            (call 'toot 'post "Nest ssh6 up")
            (mail "localhost" 25 "mpech@envs.net" (quote "mpech@envs.net" "pe@pijul.org") "Nest ssh6 up") ) )
      (rc DB 'ssh6 Now)
      (bye) ) )
(de ssh4 ()
   (let
      (Now (bool (call 'bash '-c "ssh-audit -t15 -4P/home/suite/nestping/sshaudit.cfg nest.pijul.com > /dev/null"))
         Was (rc DB 'ssh4) )
      (if2 Was Now
         NIL
         (prog
            (call 'toot 'post "Nest ssh4 down")
            (mail "localhost" 25 "mpech@envs.net" (quote "mpech@envs.net" "pe@pijul.org") "Nest ssh4 down") )
         (prog
            (call 'toot 'post "Nest ssh4 up")
            (mail "localhost" 25 "mpech@envs.net" (quote "mpech@envs.net" "pe@pijul.org") "Nest ssh4 up") ) )
      (rc DB 'ssh4 Now)
      (bye) ) )
(de https6 ()
   (let
      (Now
         (call
            'bash
            '-c
            "curl --ipv6 -m15 --silent https://nest.pijul.com/pijul/pijul/changes > /dev/null")
         Was (rc DB 'https6))
      (if2 Was Now
         NIL
         (prog
            (call 'toot 'post "Nest https6 down")
            (mail "localhost" 25 "mpech@envs.net" (quote "mpech@envs.net" "pe@pijul.org") "Nest https6 down") )
         (prog
            (call 'toot 'post "Nest https6 up")
            (mail "localhost" 25 "mpech@envs.net" (quote "mpech@envs.net" "pe@pijul.org") "Nest https6 up") ) )
      (rc DB 'https6 Now)
      (bye) ) )
(de https4 ()
   (let
      (Now
         (call
            'bash
            '-c
            "curl --ipv4 -m15 --silent https://nest.pijul.com/pijul/pijul/changes > /dev/null")
         Was (rc DB 'https4))
      (if2 Was Now
         NIL
         (prog
            (call 'toot 'post "Nest https4 down")
            (mail "localhost" 25 "mpech@envs.net" (quote "mpech@envs.net" "pe@pijul.org") "Nest https4 down") )
         (prog
            (call 'toot 'post "Nest https4 up")
            (mail "localhost" 25 "mpech@envs.net" (quote "mpech@envs.net" "pe@pijul.org") "Nest https4 up") ) )
      (rc DB 'https4 Now)
      (bye) ) )
(de crates ()
   (let (Now (last-vers)  Was (rc DB 'crates))
      (unless (= Now Was)
         (call 'toot 'post (pack "crates changed: " Now))
         (mail "localhost" 25 "mpech@envs.net" "mpech@envs.net" (pack "crates changed: " Now))
         (rc DB 'crates Now) )
      (bye) ) )
(de records ()
   (let
      (Now (in '(bash -c "curl -m15 --silent https://nest.pijul.com/pijul/pijul/changes | htmlq -t code") (line T))
         Was (rc DB 'records) )
      (when (and (> (length Now) 5) (<> Now Was))
         (call 'toot 'post (pack "New record: " Now))
         (mail "localhost" 25 "mpech@envs.net" "mpech@envs.net" "New record(s).")
         (rc DB 'records Now) )
      (bye) ) )
(de mike ()
   (let (R (in '(bash -c "wget -qO- https://nest.pijul.com/pijul/pijul/changes | htmlq -t code") (line T))
         )
      (println 'R R)
      (bye)
   )
)
