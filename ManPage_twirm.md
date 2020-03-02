```
TWIRM(1)                             BSD General Commands Manual                            TWIRM(1)

NAME
     twirm -- Delete Twilio SMS message resources

SYNOPSIS
     twirm [-c config-file] [-C curl-flag] [-u account-sid] [-p auth-token] [-P] sid ...

DESCRIPTION
     twirm deletes SMS Message resources from Twilio's internal logs.

OPTIONS
     -c      Specify the configuration file.

             This file is simply a shell script that when sourced must define the ACCOUNT_SID and
             AUTH_TOKEN shell variables containing the corresponding Twilio credentials.

             If the -c flag is not specified, /etc/twilio.conf is assumed.

     -C      Pass curlflag to curl(1).

     -p      Specify authentication token, overriding AUTH_TOKEN from the configuration file, if
             any.

     -P      Read authentication token from the terminal.

     -u      Specify Account SID, overriding ACCOUNT_SID from the configuration file, if any.

EXIT STATUS
     twirm exits zero normally, or 1 if an error occurs.

     Errors returned from the Twilio REST API are reported to standard error.

SEE ALSO
     curl(1), smslen(1), twils(1), twiping(1), twilog(1).

AUTHOR
     Archie L. Cobbs <archie.cobbs@gmail.com>

BSD                                         Feb 27, 2020                                         BSD
```
