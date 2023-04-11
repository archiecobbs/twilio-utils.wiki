```
TWIMSG(1)                            BSD General Commands Manual                           TWIMSG(1)

NAME
     twimsg -- Send outgoing SMS message via the Twilio REST API

SYNOPSIS
     twimsg [-c config-file] [-C curl-flag] [-e encoding] [-F from-number] [-f file] [-m URL]
            [-t limit] [-u account-sid] [-p auth-token] [-P] [-S] [-v] dest-number

DESCRIPTION
     twimsg attempts to transmit a single outoing SMS message using the Twilio REST API to the spec-
     ified number.  The message content is read from standard input, or the specified file if the -f
     flag is used.

     Phone numbers must be specified in E.164 format, i.e., with a leading plus sign and followed by
     the country code, or else as a 5 or 6 digit short code.  As a special case, valid North Ameri-
     can (NANP) phone numbers may omit the leading +1 and contain extra characters.

     The input is automatically truncated at the point at which it would exceed limit encoded bytes
     (default 3200).

OPTIONS
     -c      Specify the configuration file.

             This file is simply a shell script that when sourced must define the ACCOUNT_SID and
             AUTH_TOKEN shell variables containing the corresponding Twilio credentials.  This file
             must also define FROM_NUMBER shell variable if the -F flag is not used to specify the
             sending SMS phone number.

             If the -c flag is not specified, /etc/twilio.conf is assumed.

     -C      Pass curlflag to curl(1).

     -e      Specify input character encoding.  The default is UTF-8.

             Invalid character data is silently discarded.

     -F      Specify the sending SMS phone number.  This flag is required if the configuration file
             does not define a default FROM_NUMBER.

     -f      Read the message content from the specified file instead of standard input.

     -m      Send an MMS message using the image found at the specified URL.  This flag may be re-
             peated to send multiple images.

     -p      Specify authentication token, overriding AUTH_TOKEN from the configuration file, if
             any.

     -P      Read authentication token from the terminal.

     -t      Truncate the message when it would exceed limit bytes.

             Because Twilio supports automatic outgoing message concatenation, the default for limit
             is 3200.  However, not all carriers support message concatenation.  Specify a value of
             -t 140 to ensure the message fits within a single SMS message chunk.

     -S      If successful, print the SMS message ID, which has the form
             SM0123456789abcdef0123456789abcdef, to standard output.

     -u      Specify Account SID, overriding ACCOUNT_SID from the configuration file, if any.

     -v      Verbose mode.  Shows more information about what's happening.

EXIT STATUS
     twimsg exits zero normally, or 1 if an error occurs.

     Errors returned from the Twilio REST API are reported to standard error.

BUGS
     The Twilio API is unable to communicate with other short codes, whether managed by Twilio or
     not.

SEE ALSO
     curl(1), smslen(1), twils(1), twirm(1), twiping(1), twilog(1).

AUTHOR
     Archie L. Cobbs <archie.cobbs@gmail.com>

BSD                                          Oct 2, 2019                                         BSD
```
