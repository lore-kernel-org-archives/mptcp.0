Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176368;
	b=gVQib6yFruI31GfuoLSepG3JI5I3UF13PypUXOVMoJaQfvdfCvJvCfJkk0QmMiliUebp
	 O78yiKLCW5d5mr5tdQfgqSKcSMExYgpqTW9Q2acUsC1Gj5ynSdLiq0cnbHtAD3+wT90Nm
	 kihNALJgj7PkjXHWGS0S3PyXIo5uLAQyUIFjlRrGMVjf9ktvieV0DtjpZvwLIlqISqeDu
	 lsc2322qJfq5dhfl1oqE3VdxDCIjvXJxXfIuMWXde9/hoyxvKsmjhGNfv8j4WeFgnkSHt
	 7BNwtZNIH859WLso7v+C0EdmMw2Txd5TiKSPQaxHLs2xqfI/91I8yOSnyHqamobHhmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176368;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=MGiVQ5zuz5lKlwrRQoJsDpeTnCfZgPi2U0mdEPLxbQA=;
	b=p5q8f4LbUd8ELNJSFPk98i6z0jA5tTaWNubawQ4Oy0Dm2Qg9QYo2/lRQHb2GojLNUiGj
	 k+7HY5vXjK9M3g3FvEkgWZhwIkp6azWOzipBSvSO9QyQc9S/ANbOH5GmFsMwNu+QM2Epb
	 J3XFDKRXFLR+bhacXRAiKSRvzi5BUIs+NbJjGE7p1p6TZGhgcJiUNN+EULObxCVXR3qdJ
	 Fjg1e3h/SMeP9Xkk+rCzPgSKJMqtkomtYJpO+tcS9rM4d79PpaQOxNrVwDyRVfFzD4gbL
	 xAJ8PLRHVxWp21TZ1rnGyLCxw2dM7CUlNA/AicidTVjnaiFXwRxt/wCuIZPdoK1XdMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LdI1mo43;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B89E606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 05:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B89E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LdI1mo43
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798176368; x=1829712368;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=MGiVQ5zuz5lKlwrRQoJsDpeTnCfZgPi2U0mdEPLxbQA=;
  b=LdI1mo43TElSdqpo7CLfYx/mpSq+l41bwzmtyoFwHIyvlJNCEN2p2ucD
   49YjbsVmCp0ucA4ZE9hoyEJMVkbX9wPNBEfG3jvmcGpQc2R5hIsBkeh/+
   61kafO6EAj5wkr7GzkabA1kvCC1ZLdxS0HOwEa5Dapiayqq1T3IAWU6g/
   0zEu+xOhcFKL/rUV+gOl8P7rYGAm3qiFYecxYMhAd1Mk3T97fD7ILOQc5
   omGwKqspmFkOrgdFF+7SwiIapXp3eHB9UUGc1hUWZF3nQcjRA/mjL7MJg
   eWAPl8o4UcUMfsRYIFDZACUFNMKgAgjljkgorAdj6fXRj4hxAqUPdaEsP
   w==;
X-CSE-ConnectionGUID: erJuwBw4TduIXB5em0dYww==
X-CSE-MsgGUID: hZgX7S8KR+2lsJCZXhgtOg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7133988"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7133988"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:26:07 -0800
X-CSE-ConnectionGUID: ++NGt6rnSfu/NXHjUDsBRw==
X-CSE-MsgGUID: Bo9EaeirR4Cdf6YOMj6ONA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21324286"
Received: from timelab-spr11.jf.intel.com ([10.166.4.187])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 21:26:06 -0800
From: Christopher S M Hall <christopher.s.hall@intel.com>
Date: Fri, 25 Dec 2026 05:12:31 +0000
Subject: [PATCH RFC net-next 02/10] timekeeping: Add
 ktime_get_system_counterval()
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-auxclock_v3_netnext-v1-2-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
In-Reply-To: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
 John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Jason Xing <kerneljasonxing@gmail.com>, 
 Andrew Lunn <andrew@lunn.ch>, Matthieu Baerts <matttbe@kernel.org>, 
 Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, 
 netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Christopher S M Hall <christopher.s.hall@intel.com>
X-Mailer: b4 0.15.2

Add and export ktime_get_system_counterval() to read the active
timekeeper clocksource's raw cycle counter and clocksource ID into a
struct system_counterval_t.

This allows the networking stack to perform a lightweight capture of
the current clocksource value (struct system_counterval_t) on packet
ingress. Later on enqueue to a socket, the clocksource is converted to
a socket's bound clock (CLOCK_REALTIME or CLOCK_AUX) via
get_device_system_crosststamp(). Add note in struct
system_counterval_t kernel-doc that @use_nsecs is only set by network
device drivers primarily to support PCIe PTM.

Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
---
 include/linux/timekeeping.h |  5 ++++-
 kernel/time/timekeeping.c   | 17 +++++++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/include/linux/timekeeping.h b/include/linux/timekeeping.h
index efa9442aaeef..2531a46af2bd 100644
--- a/include/linux/timekeeping.h
+++ b/include/linux/timekeeping.h
@@ -316,7 +316,8 @@ struct system_time_snapshot {
  *		timekeeping code to verify comparability of two cycle values.
  *		The default ID, CSID_GENERIC, does not identify a specific
  *		clocksource.
- * @use_nsecs:	@cycles is in nanoseconds.
+ * @use_nsecs:	@cycles is in nanoseconds. This field should only be set by
+ *		drivers.
  */
 struct system_counterval_t {
 	u64			cycles;
@@ -324,6 +325,8 @@ struct system_counterval_t {
 	bool			use_nsecs;
 };
 
+void ktime_get_system_counterval(struct system_counterval_t *counterval);
+
 /**
  * struct system_device_crosststamp - system/device cross-timestamp
  *				      (synchronized capture)
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index be72cfd2b1ca..0b9a0d25f56b 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -1127,6 +1127,23 @@ ktime_t ktime_get_raw(void)
 }
 EXPORT_SYMBOL_GPL(ktime_get_raw);
 
+/**
+ * ktime_get_system_counterval - Read the current system clocksource counter
+ * @counterval:	Pointer to struct receiving the cycle count and clocksource ID
+ *
+ * Reads the active timekeeper clocksource counter and records its clocksource
+ * ID. @counterval->use_nsecs is not initialized by this helper and should only
+ * be set by drivers.
+ */
+void ktime_get_system_counterval(struct system_counterval_t *counterval)
+{
+	struct clocksource *clock = READ_ONCE(tk_core.timekeeper.tkr_mono.clock);
+
+	counterval->cycles = clock->read(clock);
+	counterval->cs_id = clock->id;
+}
+EXPORT_SYMBOL_GPL(ktime_get_system_counterval);
+
 /**
  * ktime_get_ts64 - get the monotonic clock in timespec64 format
  * @ts:		pointer to timespec variable

-- 
2.34.1

