# Windows IT Support Commands Reference

> مرجع عملي لأهم أوامر Windows التي يحتاجها Junior IT Support / Help
> Desk.\
> الهدف مش حفظ كل Syntax؛ الهدف تعرف **تستخدم الأمر إمتى، يختبر إيه،
> تقرأ النتيجة إزاي، وإيه الخطوة اللي بعدها**.

------------------------------------------------------------------------

## Table of Contents

1.  [How to Use This Reference](#how-to-use-this-reference)
2.  [CMD vs PowerShell](#cmd-vs-powershell)
3.  [Network Configuration](#1-network-configuration)
4.  [Connectivity and DNS
    Troubleshooting](#2-connectivity-and-dns-troubleshooting)
5.  [More Useful Network Commands](#3-more-useful-network-commands)
6.  [System and Hardware
    Information](#4-system-and-hardware-information)
7.  [Processes and Performance](#5-processes-and-performance)
8.  [Windows Services](#6-windows-services)
9.  [Useful Windows GUI Tools](#7-useful-windows-gui-tools)
10. [Common Troubleshooting
    Workflows](#8-common-troubleshooting-workflows)
11. [What Should I Memorize?](#9-what-should-i-memorize)
12. [Quick Command Cheat Sheet](#10-quick-command-cheat-sheet)

------------------------------------------------------------------------

# How to Use This Reference

في شغل IT Support، مش مطلوب تكون حافظ مئات الأوامر. المطلوب إنك:

-   تفهم المشكلة قبل ما تختار الأمر.
-   تعرف الأمر بيختبر أو بيعرض إيه بالضبط.
-   تقدر تفسّر النتيجة، مش مجرد تشغّل الأمر.
-   تعرف الخطوة التالية بناءً على النتيجة.
-   ترجع للتوثيق أو تبحث عن الـ syntax الدقيق لما تحتاج.

**مهم:** نجاح أمر واحد لا يعني إن كل أجزاء الاتصال سليمة. كل أمر بيختبر
جزءًا معينًا من المشكلة.

------------------------------------------------------------------------

# CMD vs PowerShell

### Command Prompt (CMD)

واجهة أوامر تقليدية في Windows. أمثلة:

``` bat
ipconfig /all
ping 8.8.8.8
nslookup google.com
tasklist
systeminfo
```

### PowerShell

واجهة أقوى لإدارة Windows، وتتعامل مع Objects وبيانات يمكن تصفيتها
وترتيبها. أمثلة:

``` powershell
Get-Process
Get-Service
Get-CimInstance Win32_OperatingSystem
```

أوامر كثيرة مثل `ipconfig` و`ping` تعمل من CMD وPowerShell. لكن أوامر
`Get-...` هي PowerShell cmdlets وليست أوامر CMD تقليدية.

------------------------------------------------------------------------

# 1. Network Configuration

## `ipconfig`

**الاستخدام:** عرض إعدادات IP الأساسية لكروت الشبكة.

``` cmd
ipconfig
```

يعرض عادةً: - IPv4 Address: عنوان الجهاز داخل الشبكة. - Subnet Mask: يحدد
جزء الشبكة وجزء الأجهزة من عنوان IP. - Default Gateway: الراوتر أو
الجهاز الذي يخرج من خلاله الجهاز إلى شبكات أخرى.

**استخدمه إمتى؟** - لما جهاز مش قادر يتصل بالشبكة. - عشان تعرف الجهاز
واخد IP ولا لأ. - عشان تشوف الـ Default Gateway.

## `ipconfig /all`

**الاستخدام:** عرض تفاصيل أكثر عن كل Network Adapter.

``` cmd
ipconfig /all
```

من أهم المعلومات:

  Field              معناه
  ------------------ ----------------------------------------
  Host Name          اسم الكمبيوتر
  Physical Address   عنوان MAC لكارت الشبكة
  DHCP Enabled       هل الكارت يحصل على IP تلقائيًا من DHCP؟
  IPv4 Address       عنوان IPv4
  Subnet Mask        قناع الشبكة
  Default Gateway    البوابة الافتراضية
  DHCP Server        خادم DHCP الذي أعطى الإعدادات، إن وُجد
  DNS Servers        خوادم DNS المستخدمة

**الفرق بين `ipconfig` و`ipconfig /all`:**\
الأول يعرض ملخصًا سريعًا، والثاني يعرض تفاصيل أوسع عن كل Adapter.

**ملاحظة:** وجود `DHCP Enabled: No` لا يعني تلقائيًا وجود مشكلة؛ ممكن
يكون الجهاز مضبوطًا بعنوان Static IP بشكل مقصود.

## `ipconfig /release` و`ipconfig /renew`

تستخدم غالبًا مع كارت شبكة يعمل بـ DHCP.

``` cmd
ipconfig /release
ipconfig /renew
```

-   `/release`: يطلب من Windows تحرير عنوان IPv4 الحالي المستأجر عبر
    DHCP.
-   `/renew`: يطلب عنوانًا وإعدادات جديدة من DHCP.

**متى تستخدمهما؟** عند الاشتباه في مشكلة DHCP أو عنوان IP غير صحيح، وبعد
التأكد أن استخدامهما مناسب. قد يؤدي `/release` إلى قطع الاتصال مؤقتًا إلى
أن يتم الحصول على عنوان جديد.

## `ipconfig /flushdns`

``` cmd
ipconfig /flushdns
```

يمسح DNS Resolver Cache المحلي في Windows.

**متى يفيد؟** لو الجهاز يحتفظ بنتيجة DNS قديمة أو غير صحيحة.\
**مهم:** الأمر لا يصلح DNS Server نفسه ولا يغيّر إعدادات DNS؛ هو يمسح الـ
cache المحلي فقط.

------------------------------------------------------------------------

# 2. Connectivity and DNS Troubleshooting

## `ping`

**الاستخدام:** اختبار إمكانية الوصول إلى جهاز أو عنوان IP باستخدام ICMP
Echo Request / Echo Reply.

``` cmd
ping 192.168.1.1
ping 8.8.8.8
ping google.com
ping -n 4 8.8.8.8
```

-   `ping 192.168.1.1`: غالبًا اختبار الوصول إلى الـ Default Gateway في
    شبكة منزلية، إذا كان هذا هو عنوانه.
-   `ping 8.8.8.8`: اختبار الوصول إلى عنوان IP عام دون الحاجة إلى DNS.
-   `ping google.com`: يحتاج أولًا إلى DNS لتحويل الاسم إلى IP، ثم يحاول
    اختبار الوصول باستخدام ICMP.
-   `-n 4`: إرسال أربع محاولات في Windows.

### قراءة النتيجة

-   `Reply from ...`: وصل رد على ICMP Echo Request.
-   `Request timed out`: لم يصل رد خلال المهلة. لا يثبت وحده أن الجهاز
    متوقف؛ قد يكون ICMP محجوبًا بجدار ناري.
-   `Destination host unreachable`: الجهاز أو وسيط في الطريق أفاد بأنه
    لا يستطيع الوصول إلى الوجهة.
-   `Packets: Sent / Received / Lost`: ملخص عدد الحزم المرسلة والمستلمة
    والمفقودة.

**قاعدة مهمة:**\
نجاح `ping 8.8.8.8` مع فشل `ping google.com` يجعل DNS احتمالًا يستحق
الفحص، لكنه ليس دليلًا قاطعًا وحده. استخدم `nslookup` لعزل اختبار DNS.

## `nslookup`

**الاستخدام:** الاستعلام عن DNS لمعرفة هل يمكن تحويل اسم Domain إلى IP
أم لا.

``` cmd
nslookup google.com
nslookup google.com 8.8.8.8
```

-   الأمر الأول يستخدم DNS Server المحدد في إعدادات الجهاز.
-   الأمر الثاني يطلب من DNS Server المحدد `8.8.8.8` تنفيذ الاستعلام.

### قراءة النتيجة

-   `Server`: خادم DNS الذي تم إرسال الاستعلام إليه.
-   `Address`: عنوان خادم DNS.
-   `Name` و`Address` في الإجابة: اسم النطاق والعنوان أو العناوين التي
    رجع بها DNS.
-   `DNS request timed out`: لم يصل رد DNS في الوقت المحدد.

**لو ظهر `Server: UnKnown`:**\
هذا لا يعني بالضرورة أن DNS لا يعمل. قد يكون عنوان خادم DNS معروفًا، لكن
لا يوجد Reverse DNS record يترجم عنوانه إلى اسم.

**الفرق بين `ping` و`nslookup`:**

  Command                 What it checks
  ----------------------- ------------------------------------
  `ping 8.8.8.8`          الوصول إلى IP باستخدام ICMP
  `ping google.com`       DNS أولًا، ثم محاولة ICMP
  `nslookup google.com`   استعلام DNS وتحويل الاسم إلى عنوان

## `tracert`

**الاستخدام:** عرض المسار التقريبي الذي تسلكه الحزم للوصول إلى وجهة.

``` cmd
tracert google.com
tracert 8.8.8.8
```

يعرض الـ hops، أي أجهزة التوجيه التي تظهر على الطريق. يستخدم TTL بطريقة
تساعد في إظهار كل hop.

**ملاحظات:** - ظهور `* * *` لا يعني بالضرورة أن المسار توقف؛ قد يكون
جهاز وسيط لا يرد على رسائل التشخيص. - قد تختلف النتيجة حسب الشبكة والـ
firewall.

## `pathping`

``` cmd
pathping 8.8.8.8
```

يجمع بين فكرة `ping` و`tracert` ويستغرق وقتًا أطول؛ يساعد في تحليل فقد
الحزم على طول المسار.

------------------------------------------------------------------------

# 3. More Useful Network Commands

## `hostname`

``` cmd
hostname
```

يعرض اسم الكمبيوتر على الشبكة.

## `getmac`

``` cmd
getmac
getmac /v
```

يعرض عناوين MAC الخاصة بواجهات الشبكة. استخدمه عند الحاجة لمعرفة عنوان
كارت شبكة معين.

## `arp -a`

``` cmd
arp -a
```

يعرض جدول ARP الذي يربط عناوين IPv4 المحلية بعناوين MAC التي تعلمها
الجهاز.

**يفيد في:** فحص معلومات الأجهزة التي تواصل معها جهازك على الشبكة
المحلية.\
**مهم:** ليس أداة لاكتشاف كل أجهزة الشبكة بشكل مضمون.

## `route print`

``` cmd
route print
```

يعرض جدول التوجيه (Routing Table)، الذي يوضح المسارات التي يستخدمها
Windows لإرسال حركة الشبكة.

يفيد عند وجود أكثر من Network Adapter أو VPN أو مشكلة في اختيار المسار.

## `netstat`

``` cmd
netstat
netstat -ano
netstat -ano | findstr :443
```

يعرض اتصالات الشبكة ومنافذ الاستماع.

مع `-ano`: - `-a`: الاتصالات ومنافذ الاستماع. - `-n`: عرض العناوين
والمنافذ كأرقام. - `-o`: عرض PID للعملية المرتبطة بالاتصال.

يمكن استخدام PID للبحث عن البرنامج في `tasklist`.

------------------------------------------------------------------------

# 4. System and Hardware Information

## `systeminfo`

**الاستخدام:** عرض ملخص واسع عن نظام Windows والجهاز.

``` cmd
systeminfo
```

يعرض معلومات مثل: - OS Name وOS Version. - System Manufacturer وSystem
Model. - System Type. - Processor. - BIOS Version. - Total Physical
Memory. - Windows installation / boot information وبعض معلومات الشبكة.

**متى تستخدمه؟** عند جمع معلومات الجهاز قبل troubleshooting أو عند توثيق
مواصفاته وإصدار Windows.

## `whoami`

``` cmd
whoami
whoami /groups
```

-   الأول يعرض حساب المستخدم الحالي.
-   الثاني يعرض المجموعات التي ينتمي إليها المستخدم.

يفيد في التحقق من الحساب الذي تعمل به وبعض معلومات الصلاحيات.

## `winver`

``` cmd
winver
```

يفتح نافذة تعرض إصدار Windows ومعلومات الـ version/build.

## `WMIC` --- Legacy Tool

WMIC كان وسيلة قديمة للاستعلام عن معلومات WMI من سطر الأوامر. أصبح
Deprecated، وقد لا يكون متوفرًا في بعض إصدارات Windows الحديثة.

أمثلة قديمة:

``` cmd
wmic cpu get LoadPercentage
wmic OS get FreePhysicalMemory,TotalVisibleMemorySize /Value
wmic logicaldisk get Caption,FreeSpace,Size
```

**الفكرة:** الاستعلام عن بيانات مثل المعالج والذاكرة والأقراص. لا تحتاج
إلى حفظ WMIC؛ افهم نوع المعلومة التي تبحث عنها واستخدم البديل الحديث عند
توفره.

### Modern alternative: `Get-CimInstance`

PowerShell يوفر `Get-CimInstance` للاستعلام عن معلومات النظام عبر CIM.

``` powershell
Get-CimInstance Win32_Processor
Get-CimInstance Win32_OperatingSystem
Get-CimInstance Win32_LogicalDisk
```

أمثلة أكثر تحديدًا:

``` powershell
Get-CimInstance Win32_Processor |
    Select-Object Name, LoadPercentage

Get-CimInstance Win32_OperatingSystem |
    Select-Object TotalVisibleMemorySize, FreePhysicalMemory

Get-CimInstance Win32_LogicalDisk |
    Select-Object DeviceID, Size, FreeSpace
```

**مصطلح مهم:** `Win32_Processor` و`Win32_OperatingSystem`
و`Win32_LogicalDisk` أسماء CIM classes تصف أنواع بيانات مختلفة عن
الجهاز.

------------------------------------------------------------------------

# 5. Processes and Performance

## يعني إيه Process؟

الـ Process هي نسخة شغالة حاليًا من برنامج أو خدمة. مثلًا، عند فتح
Notepad، Windows ينشئ Process لتشغيله.

## `tasklist` --- CMD

**الاستخدام:** عرض البرامج والعمليات التي تعمل حاليًا.

``` cmd
tasklist
tasklist /FI "IMAGENAME eq notepad.exe"
tasklist /FI "PID eq 1234"
```

-   `IMAGENAME`: فلترة حسب اسم البرنامج.
-   `PID`: رقم تعريف العملية Process ID.

مثال: لو `netstat -ano` أظهر PID معينًا، يمكنك البحث عنه في `tasklist`.

## `taskkill` --- CMD

``` cmd
taskkill /PID 1234
taskkill /PID 1234 /F
taskkill /IM notepad.exe
```

ينهي Process حسب PID أو اسم الملف التنفيذي.

-   `/F`: فرض إنهاء العملية.

**تحذير:** لا تستخدم `taskkill /F` عشوائيًا؛ قد يؤدي إلى فقد بيانات غير
محفوظة أو التأثير على برنامج مهم. تأكد من اسم العملية وسبب إنهائها.

## `Get-Process` --- PowerShell

**الاستخدام:** عرض العمليات الحالية ومعلومات عنها، مثل الاسم وPID
واستهلاك الذاكرة.

``` powershell
Get-Process
Get-Process notepad
Get-Process -Id 1234
```

لعرض أعلى 10 عمليات من حيث استهلاك الذاكرة:

``` powershell
Get-Process |
    Sort-Object WorkingSet64 -Descending |
    Select-Object -First 10 ProcessName, Id,
        @{Name='MemoryMB'; Expression={[math]::Round($_.WorkingSet64 / 1MB, 2)}}
```

### فهم الأمر السابق

  ----------------------------------------------------------------------------
  Part                                     وظيفته
  ---------------------------------------- -----------------------------------
  `Get-Process`                            يجلب العمليات الحالية

  `Sort-Object WorkingSet64 -Descending`   يرتب حسب الذاكرة المستخدمة من
                                           الأكبر للأصغر

  `Select-Object -First 10`                يعرض أول 10 نتائج

  `ProcessName, Id`                        اسم العملية ورقم PID

  `WorkingSet64`                           الذاكرة الفعلية الموجودة حاليًا في
                                           RAM ضمن Working Set

  `/ 1MB`                                  تحويل القيمة من Bytes إلى MB تقريبًا
  ----------------------------------------------------------------------------

**مهم:** أعلى Process في استهلاك الذاكرة ليس بالضرورة سبب بطء الجهاز.
قارن الاستهلاك بإجمالي RAM، وراقب CPU وDisk وMemory من Task Manager،
وافحص سلوك الجهاز قبل استنتاج السبب.

## أوامر مفيدة أخرى في PowerShell

``` powershell
Get-Process | Sort-Object CPU -Descending | Select-Object -First 10
Get-Process | Where-Object {$_.ProcessName -like '*chrome*'}
```

-   المثال الأول يرتب العمليات حسب قيمة CPU التراكمية التي يعرضها
    PowerShell؛ ليست بالضرورة نسبة الاستخدام اللحظية مثل Task Manager.
-   المثال الثاني يبحث عن عمليات يحتوي اسمها على `chrome`.

------------------------------------------------------------------------

# 6. Windows Services

## يعني إيه Windows Service؟

الـ Service برنامج يعمل في الخلفية لتوفير وظيفة للنظام أو للتطبيقات، وقد
يعمل حتى دون أن يفتح المستخدم واجهة برنامج.

## `Get-Service` --- PowerShell

``` powershell
Get-Service
Get-Service -Name Spooler
```

يعرض الخدمات وحالتها. خدمة `Spooler` مرتبطة بالطباعة.

``` powershell
Get-Service |
    Where-Object {$_.Status -eq 'Running'}
```

يعرض الخدمات التي حالتها Running.

**مهم:** لا توقف أو تغيّر Startup Type لخدمة لمجرد أنك لا تعرفها. افهم
وظيفتها وتأثيرها أولًا.

## `services.msc`

يفتح واجهة Services لإدارة خدمات Windows ومراجعة حالتها وStartup Type.

------------------------------------------------------------------------

# 7. Useful Windows GUI Tools

مش كل troubleshooting لازم يتم من CMD أو PowerShell. الأدوات الرسومية
مهمة جدًا في شغل IT Support.

  -----------------------------------------------------------------------
  Tool                    Open it with            Use
  ----------------------- ----------------------- -----------------------
  Task Manager            `taskmgr`               متابعة CPU وMemory
                                                  وDisk والعمليات
                                                  وStartup apps

  Resource Monitor        `resmon`                تفاصيل أعمق عن استهلاك
                                                  الموارد

  Device Manager          `devmgmt.msc`           فحص الأجهزة والتعريفات
                                                  وحالات الأجهزة

  Event Viewer            `eventvwr.msc`          مراجعة System
                                                  وApplication logs
                                                  والأخطاء

  Services                `services.msc`          فحص وإدارة Windows
                                                  Services

  Disk Management         `diskmgmt.msc`          فحص الأقراص والأقسام
                                                  وحروف الدرايفات

  System Information      `msinfo32`              معلومات تفصيلية عن
                                                  Hardware وSoftware

  Windows Version         `winver`                معرفة إصدار Windows
                                                  وBuild

  Network Connections     `ncpa.cpl`              عرض Network Adapters
                                                  وتفعيلها أو تعطيلها

  Control Panel           `control`               الوصول إلى إعدادات
                                                  وأدوات تقليدية
  -----------------------------------------------------------------------

**ملاحظة:** افتح الأدوات بصلاحيات Administrator فقط عندما تكون المهمة
تحتاج ذلك.

------------------------------------------------------------------------

# 8. Common Troubleshooting Workflows

## Scenario A: الجهاز لا يفتح مواقع الإنترنت

ابدأ بالتدرج:

``` cmd
ipconfig
ping 127.0.0.1
ping <Default-Gateway-IP>
ping 8.8.8.8
nslookup google.com
ping google.com
```

**طريقة التفكير:** 1. راجع هل الجهاز لديه IP وSubnet Mask وGateway
مناسبين. 2. `127.0.0.1` يختبر TCP/IP stack المحلي بشكل أساسي. 3. اختبر
الـ Gateway. 4. اختبر عنوان IP عام. 5. اختبر DNS باستخدام `nslookup`. 6.
قارن نتيجة `ping` على IP بنتيجة `ping` على Domain.

لا تعتمد على نتيجة واحدة لتحديد السبب النهائي.

## Scenario B: الجهاز يبدو أنه لا يحصل على IP من DHCP

``` cmd
ipconfig /all
```

راجع: - هل `DHCP Enabled` يساوي Yes؟ - هل يوجد IPv4 مناسب؟ - هل يوجد
DHCP Server؟ - هل يوجد Default Gateway؟

عنوان يبدأ بـ `169.254.x.x` غالبًا APIPA، ويظهر عندما لا يحصل Windows على
IPv4 lease من DHCP في ظروف معينة. لكنه قد يكون طبيعيًا على Adapter
افتراضي أو شبكة معزولة لا تحتاج Gateway.

إذا كان مناسبًا وآمنًا، جرّب:

``` cmd
ipconfig /release
ipconfig /renew
```

ثم أعد فحص الإعدادات.

## Scenario C: اسم الموقع لا يتحول إلى IP

``` cmd
nslookup example.com
ipconfig /all
ipconfig /flushdns
```

راجع DNS Server المستخدم، وقارن الاستعلام مع DNS آخر موثوق إذا كان ذلك
مسموحًا في بيئة العمل. لا تغيّر إعدادات DNS على جهاز شركة دون اتباع سياسة
المكان.

## Scenario D: الجهاز بطيء

افتح:

``` cmd
taskmgr
resmon
```

راجع: - CPU usage. - Memory usage. - Disk activity. - العمليات التي
تستهلك موارد كثيرة. - هل المشكلة مستمرة أم مؤقتة؟

ويمكن استخدام:

``` powershell
Get-Process |
    Sort-Object WorkingSet64 -Descending |
    Select-Object -First 10 ProcessName, Id
```

اجمع الأدلة قبل إغلاق أي Process أو تغيير إعدادات النظام.

## Scenario E: الطابعة لا تطبع

1.  افتح `devmgmt.msc` وتأكد من حالة الطابعة والتعريف.
2.  افتح `services.msc` وابحث عن Print Spooler.
3.  افحص حالة الطابعة والاتصال بها.
4.  راجع Queue للطباعة، ورسائل الخطأ.
5.  لا تمسح ملفات Spool يدويًا إلا بعد فهم الإجراء واتباع سياسة الدعم.

------------------------------------------------------------------------

# 9. What Should I Memorize?

## احفظ أسماء الأوامر الأساسية ووظيفتها

  Command             لازم تكون فاهم إيه؟
  ------------------- ------------------------------
  `ipconfig`          عرض IP configuration
  `ipconfig /all`     تفاصيل كل Network Adapter
  `ping`              اختبار ICMP reachability
  `nslookup`          اختبار DNS resolution
  `tracert`           إظهار مسار الوصول
  `hostname`          اسم الكمبيوتر
  `tasklist`          العمليات الحالية
  `systeminfo`        معلومات Windows والجهاز
  `whoami`            المستخدم الحالي
  `netstat -ano`      الاتصالات والمنافذ وPID
  `Get-Process`       عمليات PowerShell ومعلوماتها
  `Get-Service`       خدمات Windows
  `Get-CimInstance`   الاستعلام عن معلومات النظام

## مش لازم تحفظ كل الـ Syntax

عادي جدًا ترجع للإنترنت أو Documentation عشان تراجع: - خيارات WMIC
القديمة. - أوامر PowerShell الطويلة. - الـ filters والـ parameters التي
لا تستخدمها يوميًا.

لكن لازم تعرف: 1. اسم الأداة أو الأمر. 2. وظيفته. 3. إمتى تستخدمه. 4.
أهم جزء في النتيجة وكيف تفسّره. 5. أي مخاطر قبل تنفيذ أمر يغيّر إعدادات أو
ينهي Process.

------------------------------------------------------------------------

# 10. Quick Command Cheat Sheet

  Goal                                Command
  ----------------------------------- -----------------------------------------
  Basic IP details                    `ipconfig`
  Full network details                `ipconfig /all`
  Release DHCP IPv4 lease             `ipconfig /release`
  Renew DHCP IPv4 lease               `ipconfig /renew`
  Clear local DNS cache               `ipconfig /flushdns`
  Test IP reachability                `ping 8.8.8.8`
  Test DNS resolution                 `nslookup google.com`
  Trace route                         `tracert google.com`
  Show computer name                  `hostname`
  Show MAC addresses                  `getmac /v`
  Show ARP table                      `arp -a`
  Show routing table                  `route print`
  Show network connections and PIDs   `netstat -ano`
  Show running processes (CMD)        `tasklist`
  Show system information             `systeminfo`
  Show current user                   `whoami`
  Show processes (PowerShell)         `Get-Process`
  Show services (PowerShell)          `Get-Service`
  Query OS information                `Get-CimInstance Win32_OperatingSystem`
  Open Task Manager                   `taskmgr`
  Open Device Manager                 `devmgmt.msc`
  Open Event Viewer                   `eventvwr.msc`
  Open Services                       `services.msc`
  Open Resource Monitor               `resmon`

------------------------------------------------------------------------

## Practical Learning Checklist

استخدم القائمة دي وأنت بتراجع. جرّب الأوامر في جهازك أو Virtual Machine،
وسجّل ملاحظاتك عن النتيجة:

-   [ ] أقدر أشرح الفرق بين `ipconfig` و`ipconfig /all`.
-   [ ] أقدر أقرأ IP وSubnet Mask وDefault Gateway وDNS Server.
-   [ ] فاهم الفرق بين اختبار `ping` على IP واختباره على Domain.
-   [ ] أقدر أستخدم `nslookup` وأحدد DNS Server ونتيجة الاستعلام.
-   [ ] فاهم إن ICMP ممكن يكون محجوب، وبالتالي Ping timeout لا يثبت وحده
    إن الجهاز متوقف.
-   [ ] أقدر أستخدم `tracert` وأفهم معنى hops ونجوم timeout بشكل مبدئي.
-   [ ] أقدر أستخدم `tasklist` وأفهم معنى PID.
-   [ ] أقدر أستخدم `Get-Process` وأرتب العمليات حسب استهلاك الذاكرة.
-   [ ] أقدر أفتح Task Manager وResource Monitor وأراجع CPU وMemory
    وDisk.
-   [ ] فاهم الفرق بين Process وService.
-   [ ] عارف إن WMIC أداة قديمة، وإن `Get-CimInstance` بديل حديث شائع
    للاستعلام عن بيانات النظام.

------------------------------------------------------------------------

## Reference Notes

هذا الملف مرجع تعليمي عملي لمهام Windows troubleshooting الشائعة. قد
تختلف بعض النتائج أو الأوامر المتاحة حسب إصدار Windows والصلاحيات
وسياسات المؤسسة.

قبل تنفيذ أي أمر يغيّر إعدادات الشبكة أو ينهي Process أو يوقف Service على
جهاز عمل، تأكد من فهم تأثيره واتباع إجراءات المؤسسة.
