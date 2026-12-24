# Hosting restrictions

This file describes the restrictions imposed by the hosting service and plan used by HASF.io.

*   Current hosting service: [InfinityFree][]
*   Current hosting plan:    [Free plan][].

> [How can InfinityFree be free?][].

## Hardware

*   [CPU power][]: confidential for security reasons.

*   [RAM use][]: confidential for security reasons.

*   Storage:

    *   [Disk space][]: ~5GB.

    *   [Inodes][]: [80,000][].

    *   [File size][]:

        *   HTML, PHP, and JS: `1MB`.

        *   htaccess:          `1KB`.

        *   All other files:   `10MB`.

    *   Databases:

        *   Quantity: 400 (based in information from [InfinityFree's home page][infinityfree]).

        *   [Size][database size]: based in "[fair usage policies][database size fair usage policies]".

## Internet traffic

*   [Database simultaneous connections][]: 4.

*   [I/O][]: confidential for security reasons.

*   Communication with clients:

    *   [Daily hits][]: 50,000.

    *   [Bandwidth][]: **unknown**.

    *   [PHP upload][] `20MB`.

    *   Allowed HTTP methods: [GET and POST][].

## Environment

*   No direct access to host environment — so, there is no possible to use command-line, system shell, environment variables, and similar things.

*   No permission to execute continuous processes in background.

*   Programs made available:

    *   Apache HTTPD Server;

    *   PHP's Interpreter; and

    *   MariaDB.

*   No permission to manage manually the version of the made available software.

*   No permission to read or edit the global configuration files of the made available software.

*   No remote access to data bases — only through the WEB interface made available by InfinityFree.

*   No support to User INI Files (to PHP's Interpreter).

*   No permission to override all directives defined in the HTTPD's global configuration file — the real value of `AllowOverride` is unknown, but it is not `All`.

*   Many functions and classes from PHP were disabled, limited, or received a customized behavior; a full list is not available.

*   Many features from MariaDB were disabled; a full list is not available.

## [Browser Security System][]

Websites that uses the hosting service and the free plan of the InfinityFree only are able to serve clients able to execute JavaScript and to store cookies. Besides, it blocks that external websites can do requests to applications hosted in it — including subdomains.

> See more information in:
>
> *   [What doesn’t work with this security system][]; and
>
> *   [What still works normally][].

(E.g., a website hosted in InfinityFree, that uses the domain `example.com`, will not response requests from `example.org` or `sub.example.com`, but it will response requests from `example.com` like would response requests from WEB browsers.)

Happily, **most search engines support JavaScript execution and cookies storing**, therefore websites will always be indexed normally by them; but some validator tools may report issues.

[infinityfree]: https://www.infinityfree.com/
    "Hosting service free forever"

[free plan]: https://www.infinityfree.com/premium/
    "Compare the InfinityFree's plans"

[how can infinityfree be free?]: https://forum.infinityfree.com/t/why-is-it-all-free-whats-the-catch/49224
    "Why is it all free? What’s the catch?"

[cpu power]: https://forum.infinityfree.com/t/what-does-the-cpu-limit-mean/49328
    "What does the CPU limit mean"

[ram use]: https://forum.infinityfree.com/t/what-does-the-ram-limit-mean/49334
    "What does the RAM limit mean"

[disk space]: https://forum.infinityfree.com/t/how-much-disk-space-is-free-account/80589/8
    "How much disk space is free account?"

[inodes]: https://forum.infinityfree.com/t/inode-limit-on-free-hosting/49331
    "Inode limit on free hosting"

[80,000]: https://forum.infinityfree.com/t/what-are-inodes-explained/5340
    " What are inodes? [EXPLAINED]"

[file size]: https://forum.infinityfree.com/t/file-size-and-upload-limits/49308#p-192753-file-size-limits-2
    "File size and upload limits (file size)"

[database size]: https://forum.infinityfree.com/t/mysql-database-size-video/56998/3
    "MYSQL Database size, Video"

[database size fair usage policies]: https://forum.infinityfree.com/t/database-size-limit/93470
    "Database Size limit"

[database simultaneous connections]: https://forum.infinityfree.com/t/wordpress-user-already-has-more-than-max-user-connections-active-connections/86252
    "WordPress: User […] already has more than ‘max_user_connections’ active connections"

[i/o]: https://forum.infinityfree.com/t/what-does-the-io-limit-mean/49332
    "What does the IO limit mean?"

[daily hits]: https://forum.infinityfree.com/t/what-does-the-hits-limit-mean/49330
    "What does the hits limit mean?"

[bandwidth]: https://forum.infinityfree.com/t/bandwidth/59339
    "Bandwidth"

[php upload]: https://forum.infinityfree.com/t/file-size-and-upload-limits/49308#p-192753-php-upload-limit-20-mb-1
    "File size and upload limits (php upload)"

[get and post]: https://forum.infinityfree.com/t/put-and-delete-methods/7533
    "PUT and DELETE methods"

[browser security system]: https://forum.infinityfree.com/t/browser-security-system-features-and-limitations/49353
    "Browser Security System - Features and Limitations"

[what doesn’t work with this security system]: https://forum.infinityfree.com/t/browser-security-system-features-and-limitations/49353#p-192801-what-doesnt-work-with-this-security-system-4
    "Browser Security System - Features and Limitations"

[what still works normally]: https://forum.infinityfree.com/t/browser-security-system-features-and-limitations/49353#p-192801-what-still-works-normally-5
    "Browser Security System - Features and Limitations"
