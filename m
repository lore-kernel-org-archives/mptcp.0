Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176369;
	b=bBWLEIW43lJelg6VW6R/grdVCDXf6+/41AmP5giJDMiNhl7W+snGz3vVzZl6uevx37Sc
	 MkARdGZgCB57u2P3tCtCLR8/tRYZjxyArGf7QvgHPQh0XWajCtq740uV+90qxphnoFtIx
	 WyQiqeAWm5tNIKMBFWeuk+OnCVbT+s2psFlpIkc+yzdUyas6yTgu2Atnft+mKihXGEyHn
	 6CgNAIBcypGGuglp838tPpEkHTvfTk+Y6W/SvGzD+6JlwtHSwIW7LKwc9AXc9zHVsp4S7
	 nFOfJNblcHaQY3MwipAewpQpE7hRWXkj9PhFzcHIL1FMYSCCtT+zR/YHDRrnBepaFKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176369;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=4wKUbt3AxwEBJfDNBWv3UfZi8XYQIEOQOVzsWVkfVH8=;
	b=PNcXBGSt71YmJxbM35KeFyIpTEqEvpb/CQWlMoA+BMwxMaNttkpYY/j13JvIF8k+dBNj
	 JNbJ/su/W7qnc65HCPI6j6enNmeHQtfHfIrcl2ZR+a5QjEPsns5Ad2vMAn5eUyd12wfM+
	 9y5rR9OJP02vRAiOKYfM3BCmbBp5dHevwj8lGEOMauvyJWxUGmoKRkN7oN1TeqOiXwNYP
	 2v25LJ9mbKHM6rSpPIqo9kugdLi12bT/gU+4Fz3qlhiUgc/kAMPC2lBrX/Wk0hXSjqtNN
	 Q5J1o/rGiJcO1/Bs0rNb4uYf00YN0vaostPyaIgmhaxboHghvafGvWbPDnmfkpgWFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D9+FTWOv;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A1B606A6BD
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 05:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A1B606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D9+FTWOv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798176369; x=1829712369;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=4wKUbt3AxwEBJfDNBWv3UfZi8XYQIEOQOVzsWVkfVH8=;
  b=D9+FTWOvCnVd6fu8xwFenkHorqeAsJSLQ/jummkR61lu/Ee2Rtc5EiqK
   k5Q5mtjxGMmvvHuM9yMazMs3oIyZDK+yMnOeZDiXLtkx0KYn1fGSJwcEY
   iwsLSN/QI8dtKl+0woJMdBSLmMO05Zvk6x3zZnAW5NsCDpF0Ae8iajzw6
   54ChGOjNvT0foOjH2iEVplDrxP02KDqw4nIdmbHOG8GTAm3Jg6C05vz4E
   EVvM20VyyF41IIS6FI/VC04QFscUqv5vOXKpv8EsMysd77YKUzalLF6sl
   4OjZKK+uIQ3dvqbaOPK0KWSdTg6vD2bJMFS5uxyJMKjUVjlTcMKBvE6ZJ
   w==;
X-CSE-ConnectionGUID: 7DCFIlZ4RgaXlAIW8bga+Q==
X-CSE-MsgGUID: ecUwyH6ATAKToXOzigXRvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7134022"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7134022"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:26:09 -0800
X-CSE-ConnectionGUID: 1NurwJgbTCmSrAbm9uBYNA==
X-CSE-MsgGUID: eunb4CINRte/r/RInN7dPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21324305"
Received: from timelab-spr11.jf.intel.com ([10.166.4.187])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 21:26:08 -0800
From: Christopher S M Hall <christopher.s.hall@intel.com>
Date: Fri, 25 Dec 2026 05:12:34 +0000
Subject: [PATCH RFC net-next 05/10] net: sock: Centralize netstamp static
 key accounting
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
Message-Id: <20261225-auxclock_v3_netnext-v1-5-c90526c21bd4@intel.com>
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

Factor out sock_wants_netstamp() and sock_update_netstamp() to track
whether a socket requires the global CLOCK_REALTIME ingress timestamp
key (netstamp_needed_key) across sock_enable_timestamp(),
sock_disable_timestamp(), sock_set_timestamping(), and sk_clone().

No functional change intended; this prepares for sockets bound to an
explicit clock ID to opt out of netstamp_needed_key.

Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
---
 net/core/sock.c | 46 +++++++++++++++++++++++++++-------------------
 1 file changed, 27 insertions(+), 19 deletions(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index 810345ebb359..8136b4921a85 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -477,13 +477,29 @@ static bool sock_needs_netstamp(const struct sock *sk)
 	}
 }
 
+static bool sock_wants_netstamp(const struct sock *sk)
+{
+	return sock_needs_netstamp(sk) &&
+	       (sk->sk_flags & SK_FLAGS_TIMESTAMP);
+}
+
+static void sock_update_netstamp(const struct sock *sk, bool had)
+{
+	bool wants = sock_wants_netstamp(sk);
+
+	if (wants && !had)
+		net_enable_timestamp();
+	else if (had && !wants)
+		net_disable_timestamp();
+}
+
 static void sock_disable_timestamp(struct sock *sk, unsigned long flags)
 {
 	if (sk->sk_flags & flags) {
+		bool had = sock_wants_netstamp(sk);
+
 		sk->sk_flags &= ~flags;
-		if (sock_needs_netstamp(sk) &&
-		    !(sk->sk_flags & SK_FLAGS_TIMESTAMP))
-			net_disable_timestamp();
+		sock_update_netstamp(sk, had);
 	}
 }
 
@@ -868,6 +884,7 @@ static int sock_timestamping_bind_phc(struct sock *sk, int phc_index)
 int sock_set_timestamping(struct sock *sk, int optname,
 			  struct so_timestamping timestamping)
 {
+	bool netstamp_old = sock_wants_netstamp(sk);
 	int val = timestamping.flags;
 	int ret;
 
@@ -907,12 +924,10 @@ int sock_set_timestamping(struct sock *sk, int optname,
 	sock_valbool_flag(sk, SOCK_TSTAMP_NEW, optname == SO_TIMESTAMPING_NEW);
 	sock_valbool_flag(sk, SOCK_TIMESTAMPING_ANY, !!(val & TSFLAGS_ANY));
 
-	if (val & SOF_TIMESTAMPING_RX_SOFTWARE)
-		sock_enable_timestamp(sk,
-				      SOCK_TIMESTAMPING_RX_SOFTWARE);
-	else
-		sock_disable_timestamp(sk,
-				       (1UL << SOCK_TIMESTAMPING_RX_SOFTWARE));
+	sock_valbool_flag(sk, SOCK_TIMESTAMPING_RX_SOFTWARE,
+			  val & SOF_TIMESTAMPING_RX_SOFTWARE);
+	sock_update_netstamp(sk, netstamp_old);
+
 	return 0;
 }
 
@@ -2577,7 +2592,7 @@ struct sock *sk_clone(const struct sock *sk, const gfp_t priority,
 
 	RCU_INIT_POINTER(newsk->sk_reuseport_cb, NULL);
 
-	if (sock_needs_netstamp(sk) && newsk->sk_flags & SK_FLAGS_TIMESTAMP)
+	if (sock_wants_netstamp(newsk))
 		net_enable_timestamp();
 
 	rcu_read_lock();
@@ -4051,17 +4066,10 @@ EXPORT_SYMBOL(sock_gettstamp);
 void sock_enable_timestamp(struct sock *sk, enum sock_flags flag)
 {
 	if (!sock_flag(sk, flag)) {
-		unsigned long previous_flags = sk->sk_flags;
+		bool had = sock_wants_netstamp(sk);
 
 		sock_set_flag(sk, flag);
-		/*
-		 * we just set one of the two flags which require net
-		 * time stamping, but time stamping might have been on
-		 * already because of the other one
-		 */
-		if (sock_needs_netstamp(sk) &&
-		    !(previous_flags & SK_FLAGS_TIMESTAMP))
-			net_enable_timestamp();
+		sock_update_netstamp(sk, had);
 	}
 }
 

-- 
2.34.1

